class Omnesis < Formula
  desc "Index and search a private library from your own computers"
  homepage "https://omnesis.dev"
  version "0.10.7"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.7/Omnesis-0.10.7-darwin-arm64.tar.gz"
      sha256 "4b383bccb9abefe425d035196dc7ad8cdf385e5fa629ab42b9bcd22f5f7566d7"
    end
    on_intel do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.7/Omnesis-0.10.7-darwin-x64.tar.gz"
      sha256 "51ea7f0c76fecbe3323f5adf5c02661f4ec6cd3f572e769c18ac1e3d8f000c80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.7/Omnesis-0.10.7-linux-arm64.tar.gz"
      sha256 "d4d1d951031f59ba196ea9c171062603ff2cd44cca17239b690abf6a8241ee37"
    end
    on_intel do
      url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.7/Omnesis-0.10.7-linux-x64.tar.gz"
      sha256 "f0d17aac39867df8ce0f7f40d0310e608120a6a6a072e81544eaf70664ee0556"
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
