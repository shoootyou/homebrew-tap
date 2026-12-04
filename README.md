# shoootyou/homebrew-tap

Personal [Homebrew](https://brew.sh) tap by [@shoootyou](https://github.com/shoootyou).
Contains casks and formulae for the apps and command line tools maintained in this GitHub account.

---

## What the tap offers

| Name | Kind | Installs | Platforms | Project |
|------|------|----------|-----------|---------|
| `stay-awake` | cask | Stay Awake, a menu bar app that keeps your Mac awake | macOS on Apple silicon | [shoootyou/stay-awake](https://github.com/shoootyou/stay-awake) |
| `litegauge` | cask | `litegauge`, a command line tool that checks whether a LiteLLM key has budget for a model | macOS and Linux, arm64 and x86-64 | [shoootyou/litegauge](https://github.com/shoootyou/litegauge) |
| `nakama` | formula | `nakama`, a command line tool that installs a set of agents for OpenCode into a workspace | macOS and Linux, arm64 and x86-64 | `shoootyou/nakama` (private) |

> **Note:** each entry is created and updated automatically by the release pipeline of its
> project. `nakama` arrives with its first release: until then the tap has no `Formula/nakama.rb`
> and the install finds nothing.

## Install

Install each one by its full name, `shoootyou/tap/<name>`. The full name adds the tap, so there is no `brew tap` step, and it trusts the one item you name and nothing else in the tap. Since version 6, Homebrew does not load a tap outside its official ones until you trust it, so after a plain `brew tap shoootyou/tap` it refuses a short name such as `stay-awake`.

### Stay Awake

```sh
brew install shoootyou/tap/stay-awake
```

To upgrade later:

```sh
brew upgrade shoootyou/tap/stay-awake
```

### litegauge

```sh
brew install shoootyou/tap/litegauge
```

To upgrade later:

```sh
brew upgrade shoootyou/tap/litegauge
```

### nakama

The repository of `nakama`, `shoootyou/nakama`, is private, and Homebrew downloads the release with your own GitHub login. You need an account that can read that repository and the [GitHub CLI](https://cli.github.com) signed in with it:

```sh
gh auth login
brew install shoootyou/tap/nakama
```

`gh auth login` asks for the `repo` scope by default, and the download needs it. Homebrew uses the first GitHub credential it finds, in this order: `HOMEBREW_GITHUB_API_TOKEN`, the `gh` session, and on macOS a token that git saved in the keychain for github.com. A token in `HOMEBREW_GITHUB_API_TOKEN` is therefore used instead of your `gh` login, and whichever one Homebrew finds needs the `repo` scope.

Without access, the install stops before it downloads anything:

```
Error: nakama: Download failed: https://api.github.com/repos/shoootyou/nakama/releases/assets/<id>
GitHub refused the release asset. It belongs to a private repository of `shoootyou`: the GitHub account needs access to that repository, and the token needs the `repo` scope (`gh auth refresh -s repo`). If HOMEBREW_GITHUB_API_TOKEN is set, Homebrew uses it before `gh`: it needs the `repo` scope too, or unset it.
```

When Homebrew finds none of the three, the second line reads ``no GitHub credentials: run `gh auth login` or set HOMEBREW_GITHUB_API_TOKEN``.

To upgrade later:

```sh
brew upgrade shoootyou/tap/nakama
```

## How the private download works

Homebrew has no supported way to download a file from a private release, so this tap carries the class that does it: `GitHubReleaseAssetDownloadStrategy`, in [`lib/github_release_asset_download_strategy.rb`](lib/github_release_asset_download_strategy.rb). It reads your GitHub token through Homebrew and sends it only to `https://api.github.com/repos/shoootyou/<repository>/releases/assets/<id>`, in a header file that never appears on a command line. It refuses any other URL before it reads the token, and it follows the redirect to GitHub's storage host without it. The class relies on Homebrew internals, so [a workflow](.github/workflows/test.yml) installs a public release asset through it every week and on every pull request, and fails when a Homebrew update breaks them. A formula, and anything under `lib/`, runs on every user's machine with their GitHub token in reach, so read the whole diff of a pull request that touches them before you merge it.

## Issues & contributing

- **Stay Awake bugs / feature requests** → [shoootyou/stay-awake issues](https://github.com/shoootyou/stay-awake/issues)
- **litegauge bugs / feature requests** → [shoootyou/litegauge issues](https://github.com/shoootyou/litegauge/issues)
- **nakama bugs / feature requests** → the issues of `shoootyou/nakama`, open to whoever can read that repository
- **Problems with a cask or the formula** (bad sha256, wrong URL, etc.) → open an issue in this repo

Please do not open issues here for app-level feedback — use the upstream app repos above.

## License

The cask formulae in this tap are MIT-licensed (same as the tap itself). Each packaged
application carries its own license — see the respective app repository for details.
