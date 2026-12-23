# Omnesis for Homebrew

This is the official Homebrew tap for [Omnesis](https://github.com/omnesis-dev/Omnesis). A tap is a Git repository where Homebrew finds installation instructions.

Install on macOS or Linux with Homebrew, then run setup as your regular user.

```sh
brew install --formula omnesis-dev/tap/omnesis
omnesis setup
```

Choose a gateway, a collector, or both on this machine. Run `omnesis update` to check for updates. See the [installation guide](https://omnesis.dev/docs/install) for other ways to install.

## Experimental Mac app

To install the graphical preview on Apple silicon or Intel, run the following command and open Omnesis in Applications.

```sh
brew install --cask omnesis-dev/tap/omnesis
```

The cask installs the same app as the DMG on the [GitHub release](https://github.com/omnesis-dev/Omnesis/releases/latest). The formula above installs the command-line tools.

## Maintaining this tap

Follow the [release guide](https://github.com/omnesis-dev/Omnesis/blob/main/docs/releasing.md#promote-the-homebrew-tap). Verify the Homebrew archive against the GitHub release checksums. Check the version, download URLs and digests in `Formula/omnesis.rb` and `Casks/omnesis.rb` and test both on supported systems before merging.
