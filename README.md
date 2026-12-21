# Omnesis for Homebrew

This is the official Homebrew tap for [Omnesis](https://github.com/omnesis-dev/Omnesis). A tap is a Git repository where Homebrew finds installation instructions.

Install on macOS or Linux with Homebrew, then run setup as your regular user.

```sh
brew install --formula omnesis-dev/tap/omnesis
omnesis setup
```

Choose a gateway, a collector, or both on this machine. Run `omnesis update` to check for updates. See the [installation guide](https://omnesis.dev/docs/install) for other ways to install.

## Maintaining this tap

Follow the [release guide](https://github.com/omnesis-dev/Omnesis/blob/main/docs/releasing.md#promote-the-homebrew-tap). Verify the Homebrew archive against the GitHub release checksums. Check the version, download URLs and digests in `Formula/omnesis.rb` and test the formula on supported systems before merging.
