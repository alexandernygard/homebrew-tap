# alexandernygard/tap

Homebrew casks and formulae for my apps.

Install an app by its full name, which also tells Homebrew to trust it:

```sh
brew install --cask alexandernygard/tap/ur
```

If you `brew tap alexandernygard/tap` first and use short names, run `brew trust alexandernygard/tap` once, since Homebrew ignores casks from taps it doesn't trust.

| Name | What it is | Install |
|---|---|---|
| [Ur](https://github.com/alexandernygard/ur) | Keyboard-first time tracker for the work day (macOS 14+) | `brew install --cask alexandernygard/tap/ur` |
| [GH Watcher](https://github.com/alexandernygard/gh-watcher) | Live monitor for GitHub repositories, pull requests and CI, with a menu bar status item (macOS 26+) | `brew install --cask alexandernygard/tap/gh-watcher` |
| [Dockyard](https://github.com/alexandernygard/dockyard) | Workbench for building, testing, and releasing macOS apps (Apple Silicon, macOS 14+) | `brew install --cask alexandernygard/tap/dockyard` |
| [Emoji](https://github.com/alexandernygard/emoji) | Native menu bar emoji picker (macOS 14+) | `brew install --cask alexandernygard/tap/emoji` |
| [Glimpse](https://github.com/alexandernygard/glimpse) | Hotkey screenshots and notes that Claude titles, sorts and summarises (macOS 14+) | `brew install --cask alexandernygard/tap/glimpse` |

Update everything with `brew upgrade`.

## Opening an app the first time

Dockyard and Emoji are signed with Developer ID and notarized by Apple. For older releases, macOS may stop the first launch with a message that it can't verify the developer. If you trust the download, click **Done**, open **System Settings → Privacy & Security**, and click **Open Anyway**.

## Adding a project

Mac apps go in `Casks/`, command-line tools in `Formula/`. Each project publishes its own GitHub releases; the file here only points at the latest one. A project's release workflow updates its file using a `HOMEBREW_TAP_TOKEN` secret, a fine-grained token with *Contents: read and write* on this repo only. See [ur's workflow](https://github.com/alexandernygard/ur/blob/main/.github/workflows/release.yml) for an example.

The Check workflow runs `brew style` and `brew audit` and installs every cask on each push.
