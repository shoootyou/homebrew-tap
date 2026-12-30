# shoootyou/homebrew-tap

The [Homebrew](https://brew.sh) tap of [@shoootyou](https://github.com/shoootyou): the apps and command line tools of this GitHub account.

| Name | Kind | What it installs | Platforms | Project |
|---|---|---|---|---|
| `stay-awake` | cask | Stay Awake, a menu bar or system tray app that keeps your computer awake | macOS on Apple silicon, Linux x86_64 | [shoootyou/stay-awake](https://github.com/shoootyou/stay-awake) |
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

## Stay Awake on macOS and Linux

The same command installs it on macOS with Apple silicon and on Linux x86_64. Homebrew refuses it on Intel Macs and on Linux arm64.

On Linux, Homebrew does not install the system libraries the app loads. Without them the install succeeds but the app does not open, so install them too:

```sh
# Debian and Ubuntu
sudo apt install libwebkit2gtk-4.1-0 libgtk-3-0 libayatana-appindicator3-1 xdotool

# Fedora
sudo dnf install webkit2gtk4.1 gtk3 libayatana-appindicator-gtk3 xdotool
```

The project's [Linux prerequisites](https://github.com/shoootyou/stay-awake#linux-prerequisites) say what else some features need and where the app has been checked.

To uninstall it:

```sh
brew uninstall shoootyou/tap/stay-awake
```

Add `--zap` to remove your settings too. On Linux it also removes the Launch at Login entry and the app's data.

## More

- [Private releases](docs/private-releases.md): how `nakama` is downloaded, which GitHub credential Homebrew uses, what the errors mean.
- [Maintaining the tap](docs/maintaining.md): who writes each cask and formula, the code under `lib/`, and the workflow that checks it.

## Issues

- A problem with an app or a tool: the issues of its project, [stay-awake](https://github.com/shoootyou/stay-awake/issues), [litegauge](https://github.com/shoootyou/litegauge/issues), or `shoootyou/nakama` for whoever can read it.
- A problem with a cask or the formula itself, such as a wrong URL or checksum: an issue in this repository.

## Licence

The tap is under the [MIT licence](LICENSE). Each app and tool carries its own licence, in its project.
