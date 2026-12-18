# Omnesis for Homebrew

This is the official Homebrew tap for [Omnesis](https://github.com/omnesis-dev/Omnesis). A tap is a Git repository where Homebrew finds installation instructions.

**No packages are available in this tap yet.** For current installation options, see the [Omnesis installation guide](https://omnesis.dev/docs/install).

## Planned installation options

Once the recipes are published, add the tap once per machine.

```sh
brew tap omnesis-dev/tap
```

Choose the installation that fits that machine.

| What you want | Command after publication |
| --- | --- |
| The command-line version on macOS or Linux, with a gateway, a collector, or both | `brew install --formula omnesis-dev/tap/omnesis` |
| The macOS Desktop app, the same app distributed in the signed DMG | `brew install --cask omnesis-dev/tap/omnesis` |

The formula installs the software. Run `omnesis setup` to choose what runs locally. The Desktop app guides you through setup in its interface.

## Maintaining this tap

Follow the [release guide](https://github.com/omnesis-dev/Omnesis/blob/main/docs/releasing.md#promote-the-homebrew-tap). Verify the Homebrew archive against the GitHub release checksums and review each download URL and digest. Update `Formula/omnesis.rb` for the command-line package. Update `Casks/omnesis.rb` only when both signed Mac disk images are available. Keep the previous cask on a command-line-only release.

Test the recipes on supported systems before merging. Update the availability notice above when the first recipes land.
