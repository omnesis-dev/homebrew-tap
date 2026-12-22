class Omnesis < Formula
  desc "Index and search a private library from your own computers"
  homepage "https://omnesis.dev"
  version "0.10.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.1/Omnesis-0.10.1-darwin-arm64.tar.gz"
      sha256 "16df2d91d97c9a9331ad4f8c021d7fc3a77b07d5cd2a02a0a839b0a48c840a5c"
    end
    on_intel do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.1/Omnesis-0.10.1-darwin-x64.tar.gz"
      sha256 "c76e2751ba3de3144400bda9c9c5ea3058528fb67d4c2982e40c7e9322b9f65b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.1/Omnesis-0.10.1-linux-arm64.tar.gz"
      sha256 "b23c543198e1f128ef130fd1020c9912ba623ea55ae064ce278e596d49a8b1ce"
    end
    on_intel do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.1/Omnesis-0.10.1-linux-x64.tar.gz"
      sha256 "d19780130b93f30e5226dcced6c773691b8e2140d8d53bb280b7e3a2411aeadf"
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
