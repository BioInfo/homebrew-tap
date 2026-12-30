# BioInfo Homebrew tap

Install my Mac apps with [Homebrew](https://brew.sh).

| App | What it does | Needs | Install |
|---|---|---|---|
| [Headroom](https://github.com/BioInfo/headroom) | Shows how much you have left on each of your AI coding subscriptions, in the menu bar | macOS 14 or later, Apple silicon | `brew install --cask bioinfo/tap/headroom` |
| [Meridian](https://github.com/BioInfo/meridian-releases) | File manager with Markdown notes and an AI panel | macOS 27 or later, Apple silicon | `brew install --cask bioinfo/tap/meridian` |

Both apps update themselves, so `brew upgrade` skips them.

To remove one along with its settings and saved data: `brew uninstall --zap --cask headroom` (or `meridian`).

## License

MIT, for the files in this tap. Each app has its own license.
