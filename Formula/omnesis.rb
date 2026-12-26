class Omnesis < Formula
  desc "Index and search a private library from your own computers"
  homepage "https://omnesis.dev"
  version "0.10.5"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.5/Omnesis-0.10.5-darwin-arm64.tar.gz"
      sha256 "b4d0167476477f5d25f169e95f99802411f8c3c2cbc84adaff268fdd85578594"
    end
    on_intel do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.5/Omnesis-0.10.5-darwin-x64.tar.gz"
      sha256 "f5a4f1e7f16fb6321f30f49d2fc452e8e07054661aba1999a846ed2350e4f7dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.5/Omnesis-0.10.5-linux-arm64.tar.gz"
      sha256 "306f244402050ad896898b4030c1f0f579e258db2aa9965eec1b97286c6b928e"
    end
    on_intel do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.5/Omnesis-0.10.5-linux-x64.tar.gz"
      sha256 "97f0a275000dafc589458f1fe0af1be31b9d821fb9880f749d89b6ee15318400"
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
