# Private releases

`nakama` is released in a private repository, `shoootyou/nakama`. Homebrew has no supported way to download a file from a private release, so this tap carries a download strategy that does it with your own GitHub login: `ShoootyouGitHubReleaseAssetDownloadStrategy`, in [`lib/shoootyou_github_release_asset_download_strategy.rb`](../lib/shoootyou_github_release_asset_download_strategy.rb). [`Formula/nakama.rb`](../Formula/nakama.rb) names it for each of its four archives.

## What you need

An account that can read `shoootyou/nakama`, and a GitHub token for it that Homebrew can find. The simplest is the GitHub CLI:

```sh
gh auth login
brew install shoootyou/tap/nakama
```

Homebrew uses the first credential it finds, in this order:

1. `HOMEBREW_GITHUB_API_TOKEN`, when it is set.
2. The GitHub CLI's login, read with `gh auth token --hostname github.com`.
3. On macOS, a token that git saved in the keychain for `github.com`.

A token earlier in the list is used even when a later one would work. If `HOMEBREW_GITHUB_API_TOKEN` holds a token without access, the install fails although your `gh` login has it: fix that token or unset the variable.

The token needs the `repo` scope. `gh auth login` asks for it by default, and `gh auth refresh -s repo` adds it to a login that lacks it.

If `gh auth status` shows you logged in and Homebrew still finds no credential, give it the token for that shell:

```sh
export HOMEBREW_GITHUB_API_TOKEN="$(gh auth token)"
```

## How the download works

For each URL of the form `https://api.github.com/repos/shoootyou/<repository>/releases/assets/<id>`, the strategy:

1. Checks the URL before it reads any token. Any other host, owner or path is refused.
2. Reads the token through Homebrew (the order above).
3. Asks the GitHub API for the asset's name, which must be a `.tar.gz` archive, and saves the download under that name.
4. Downloads the asset from the same API URL. GitHub usually answers with a redirect to its storage host, and curl follows it without the token.

Homebrew then checks the archive against the `sha256` in the formula, as for any download.

## Where the token goes

- To `https://api.github.com/repos/shoootyou/<repository>/releases/assets/<id>` and nowhere else. Any repository of `shoootyou` is allowed, and no other owner.
- In an `Authorization` header that curl reads from a file. The file sits in a temporary directory, is readable by you alone and is deleted after the request.

It never goes on a command line, where other processes could read it, into an error message, or to the storage host the download is redirected to. Homebrew also receives it as a secret, which it hides in what it prints.

## When the install fails

Homebrew prints the URL that failed and, on the next line, the strategy's reason:

```
Error: nakama: Download failed: https://api.github.com/repos/shoootyou/nakama/releases/assets/<id>
<reason>
```

| Reason | What it means | What to do |
|---|---|---|
| ``no GitHub credentials: run `gh auth login` or set HOMEBREW_GITHUB_API_TOKEN`` | Homebrew found none of the three credentials. | Run `gh auth login`, or set the variable as above. |
| ``GitHub refused the release asset. It belongs to a private repository of `shoootyou`: the GitHub account needs access to that repository, and the token needs the `repo` scope (`gh auth refresh -s repo`). If HOMEBREW_GITHUB_API_TOKEN is set, Homebrew uses it before `gh`: it needs the `repo` scope too, or unset it.`` | GitHub answered 401, 403 or 404. The strategy gives this one message for both causes: an account that cannot read the repository, and a token without the scope. | Check the account's access, run `gh auth refresh -s repo`, and check or unset `HOMEBREW_GITHUB_API_TOKEN`. |
| `url_not_allowed: only https://api.github.com/repos/shoootyou/<repository>/releases/assets/<id> receives a GitHub token (host: <host>)` | The formula names a URL the strategy refuses. Nothing was sent. | Report it in an issue here: the formula is wrong. |
| `metadata request failed: curl exit <n>` | curl failed before GitHub answered, for example with no connection. | Check the connection and try again. |
| `HTTP <status>` | GitHub answered with a status other than the ones above. | Try again later. If it stays, report it. |
| `asset_name_invalid: <name>` | The asset is not a `.tar.gz` archive with a plain name. | Report it in an issue here. |

A `url_not_allowed` that names another owner, such as `only https://api.github.com/repos/<owner>/<repository>/releases/assets/<id> receives a GitHub token` with another owner in place of `<owner>`, comes from another tap's strategy, not from this one. Run `brew update`, so that your copy of this tap has its own strategy, and install again.

## Why the strategy has its own name

Homebrew loads the formulae of every tap it needs into one Ruby process, and a class in a tap's `lib/` is a top-level Ruby class there. Two taps that each define a class of the same name end up sharing one: the file loaded second reopens the class and replaces its constants and its methods, and Homebrew warns that constants are defined twice. A formula of one tap then downloads with the other tap's rules, including which URLs may receive a token.

So the class carries the owner's name, `ShoootyouGitHubReleaseAssetDownloadStrategy`, in a file named after it, and it can load beside the strategy of any other tap. A tap that copies this strategy gives its copy a name of its own.
