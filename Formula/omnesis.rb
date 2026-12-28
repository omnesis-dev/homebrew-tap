class Omnesis < Formula
  desc "Index and search a private library from your own computers"
  homepage "https://omnesis.dev"
  version "0.10.6"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.6/Omnesis-0.10.6-darwin-arm64.tar.gz"
      sha256 "2897d7462341cb5c82751e5e5c612df582421901d01d7fc33281cfc152c089c4"
    end
    on_intel do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.6/Omnesis-0.10.6-darwin-x64.tar.gz"
      sha256 "3c7bba00af74ffb44ff5b4bb447c5e88bd98090f40a61071ae9e2d0b33a3b88f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.6/Omnesis-0.10.6-linux-arm64.tar.gz"
      sha256 "4f448dac03f9d772db75cf7b10942bc90ccf1ad8450e8b91aff6c13a4100f564"
    end
    on_intel do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.6/Omnesis-0.10.6-linux-x64.tar.gz"
      sha256 "d25a69de13976f0338fddc0d0425150d98c4e22d9edcb862a2227603b0c96987"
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
