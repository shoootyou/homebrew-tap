# shoootyou/homebrew-tap

The [Homebrew](https://brew.sh) tap of [@shoootyou](https://github.com/shoootyou): the apps and command line tools of this GitHub account.

| Name | Kind | What it installs | Platforms | Project |
|---|---|---|---|---|
| `stay-awake` | cask | Stay Awake, a menu bar app that keeps your Mac awake | macOS on Apple silicon | [shoootyou/stay-awake](https://github.com/shoootyou/stay-awake) |
| `litegauge` | cask | `litegauge`, a command line tool that checks whether a LiteLLM key has budget for a model | macOS and Linux, arm64 and x86-64 | [shoootyou/litegauge](https://github.com/shoootyou/litegauge) |
| `nakama` | formula | `nakama`, a command line tool that installs a set of agents for OpenCode into a workspace | macOS and Linux, arm64 and x86-64 | `shoootyou/nakama` (private) |

## Install

```sh
brew install shoootyou/tap/stay-awake
brew install shoootyou/tap/litegauge
brew install shoootyou/tap/nakama
```

To upgrade, use the same full name:

```sh
brew upgrade shoootyou/tap/stay-awake
brew upgrade shoootyou/tap/litegauge
brew upgrade shoootyou/tap/nakama
```

The full name adds the tap and trusts only the item you name, so there is no `brew tap` step. Homebrew does not load a tap outside its official ones until you trust it, so after a plain `brew tap shoootyou/tap` a short name such as `stay-awake` fails.

`nakama` comes from a private repository: you need the [GitHub CLI](https://cli.github.com) logged in (`gh auth login`) with an account that can read `shoootyou/nakama`. [Private releases](docs/private-releases.md) explains the download and its errors.

## More

- [Private releases](docs/private-releases.md): how `nakama` is downloaded, which GitHub credential Homebrew uses, what the errors mean.
- [Maintaining the tap](docs/maintaining.md): who writes each cask and formula, the code under `lib/`, and the workflow that checks it.

## Issues

- A problem with an app or a tool: the issues of its project, [stay-awake](https://github.com/shoootyou/stay-awake/issues), [litegauge](https://github.com/shoootyou/litegauge/issues), or `shoootyou/nakama` for whoever can read it.
- A problem with a cask or the formula itself, such as a wrong URL or checksum: an issue in this repository.

## Licence

The tap is under the [MIT licence](LICENSE). Each app and tool carries its own licence, in its project.
