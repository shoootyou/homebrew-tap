# Maintaining the tap

## Who writes each file

The casks and the formulae are written by the releases of their projects, straight to `main`. An edit made by hand here is lost at the next release, so a fix goes into the project that writes the file.

| File | Written by | Commit |
|---|---|---|
| [`Casks/stay-awake.rb`](../Casks/stay-awake.rb) | The `distribute` job of the release workflow of [shoootyou/stay-awake](https://github.com/shoootyou/stay-awake), which calls its `distribute.yml`. It renders one cask with a macOS part, a Linux part and a checksum for each, and writes it in one API call with a token of the release GitHub App `personal-releaser`, scoped to this repository with Contents write only. | `stay-awake <version>` |
| [`Casks/litegauge.rb`](../Casks/litegauge.rb) | GoReleaser, from the `homebrew_casks` section of the release configuration of [shoootyou/litegauge](https://github.com/shoootyou/litegauge), with a fine-grained personal access token for this repository alone, Contents write, which the release job reads from 1Password. | `litegauge <version>` |
| [`Formula/nakama.rb`](../Formula/nakama.rb) | The `tap` job of the release workflow of `shoootyou/nakama`. Its `.github/release/formula.sh` renders the formula from the release's asset ids and checksums, and the job writes it with a GitHub App token in one API call. | `nakama <version>` |
| [`Formula/hammer.rb`](../Formula/hammer.rb) | The `tap` job of the release workflow of `shoootyou/hammer-project`. Its `.github/release/formula.sh` renders the formula from the release's asset ids and checksums, and the job writes it with a GitHub App token in one API call. | `hammer <version>` |

Everything else changes through pull requests: the strategy under `lib/`, the workflow and its tests, Dependabot's configuration and these pages. [`CODEOWNERS`](../.github/CODEOWNERS) makes the owner the reviewer of every change.

## The code that runs on users' machines

A formula, and anything under `lib/`, runs on the machine of whoever installs from the tap, with their GitHub token in reach. Read the whole diff of a pull request that touches them before you merge it.

The strategy in [`lib/shoootyou_github_release_asset_download_strategy.rb`](../lib/shoootyou_github_release_asset_download_strategy.rb) is described in [Private releases](private-releases.md). Two rules hold for any change to it, or for a new class under `lib/`:

- The class name starts with `Shoootyou`, and the file is named after the class. Homebrew loads the `lib/` of several taps into one Ruby process, and a name another tap also uses makes the two classes one. [Why the strategy has its own name](private-releases.md#why-the-strategy-has-its-own-name) has the details.
- The token is still checked against the allowed URL before it is read, and still travels only in a header file.

## What breaks when Homebrew changes

The strategy relies on Homebrew internals. As of Homebrew 7.0.19 it:

- overrides two private methods of `CurlDownloadStrategy`, `resolve_url_basename_time_file_size` and `_fetch`;
- passes its headers to `curl_output` and `curl_download`;
- reads the token through `GitHub::API.credentials`.

A Homebrew release that renames or changes any of these can break the download of `nakama` and `hammer` without a commit here. Homebrew has no supported way to download a private release asset, so there is nothing to move to yet.

[`.github/workflows/test.yml`](../.github/workflows/test.yml) watches for that. Its `probe` job runs on macOS, on every pull request and every Monday:

1. It updates Homebrew and prints its version.
2. It runs the strategy's tests, in [`test/`](../test/shoootyou_github_release_asset_download_strategy_test.rb), with Homebrew's own Ruby and libraries.
3. It writes a probe formula that downloads a public asset of `litegauge` 0.1.0 through the strategy, and links the checkout as `shoootyou/tap`, so the probe loads the strategy of the commit under test.
4. It installs the probe with the workflow's own token, runs `litegauge --version`, and checks that the cached download carries the asset's name, which the strategy reads from the API.

The tests stub the credential and curl, so they reach no network. They check that the token goes only to `https://api.github.com/repos/shoootyou/<repository>/releases/assets/<id>`, in a header file and never in a message, that other hosts and malformed URLs are refused before the token is read, that `Formula/nakama.rb` resolves to this strategy on all four platforms, and that the strategy loads beside a stand-in for another tap's class of the old shared name without redefining anything. To run them on a machine with Homebrew, from the root of the tap:

```sh
brew install-bundler-gems --add-groups=formula_test
brew ruby -- test/shoootyou_github_release_asset_download_strategy_test.rb --verbose
```

When `probe` fails on a Monday and no change here caused it, Homebrew changed. Read what changed in the methods above, fix the strategy in a pull request, and check that the probe passes on it.

## The install check of stay-awake

The `cask` job of the same workflow installs `stay-awake` from the checkout on Linux, on the same two triggers: on an Ubuntu 24.04 runner, which has `dpkg-deb`, and in a Fedora container, where the cask asks for Homebrew's `dpkg`. It checks that `$(brew --prefix)/bin/stay-awake` is an x86-64 executable and not a link, and that the menu entry's `Exec` is that path and its `Icon` is an absolute path of a file that exists. It does not start the app, whose system libraries are not installed there, and it does not check the macOS part. The release writes the cask to `main` with no pull request, so a broken cask shows up at the next run.

## Actions

[Dependabot](../.github/dependabot.yml) keeps the actions of the workflow at their newest releases. It checks every week and opens a pull request for what changed: minor and patch updates grouped in one, a major update alone. Each action is pinned to a commit, with its version beside it.
