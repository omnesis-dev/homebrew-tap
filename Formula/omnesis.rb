class Omnesis < Formula
  desc "Index and search a private library from your own computers"
  homepage "https://omnesis.dev"
  version "0.10.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.0/Omnesis-0.10.0-darwin-arm64.tar.gz"
      sha256 "1bcad82ce4b79a568affc2a54d7d2ea80a101379c11fc733c0c63323b53a703b"
    end
    on_intel do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.0/Omnesis-0.10.0-darwin-x64.tar.gz"
      sha256 "bb9edc6d2dfc9e1e4a3bed10ba8834352d45abfd04ef4cb1bcfe9a178005703b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.0/Omnesis-0.10.0-linux-arm64.tar.gz"
      sha256 "d2d8d43b66afb139c2ff7bdf1b992028007f5b7036178ac063f0221afbbf1b75"
    end
    on_intel do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.0/Omnesis-0.10.0-linux-x64.tar.gz"
      sha256 "804aa863d53aa5338296c22c243610fd30b31af346604bdd7ae327ae04050d15"
    end
  end

  def install
    libexec.install buildpath.children
    receipt = libexec/"omnesis-distribution.json"
    receipt.unlink
    receipt.write '{"format":1,"method":"brew"}'
    # Keep Homebrew's Mach-O relocation from invalidating DuckDB's signed trailer.
    if OS.mac?
      Dir[libexec/"packages/gateway/duckdb-extensions/**/*.duckdb_extension"].each do |extension|
        system "/usr/bin/gzip", "-n", extension
      end
    end
    bin.install_symlink libexec/"bin/omnesis"
  end

  def post_install
    return unless OS.mac?

    Dir[libexec/"packages/gateway/duckdb-extensions/**/*.duckdb_extension.gz"].each do |archive|
      system "/usr/bin/gunzip", archive
    end
  end

  def caveats
    "Run omnesis setup as your own user to configure the gateway or collector."
  end

  test do
    ENV["OMNESIS_RUNTIME_MODE"] = "test"
    ENV["OMNESIS_GATEWAY_URL"] = "https://127.0.0.1:1"
    ENV["OMNESIS_TELEMETRY"] = "off"
    assert_equal version.to_s, shell_output("#{bin}/omnesis --version").strip
  end
end
