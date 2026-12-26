cask "omnesis" do
  arch arm: "arm64", intel: "x64"

  version "0.10.5"
  sha256 arm:   "da490bf8f3d741ed8a9a98d9f4bd68343e934c93434291dbd07e9d509517713f",
         intel: "2be85185b80a77836813553263f2578536c657a7ba1167bbf9711a6293b70fef"

  url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.5/Omnesis-#{version}-macos-#{arch}.dmg"
  name "Omnesis"
  desc "Search your private library"
  homepage "https://omnesis.dev"

  auto_updates true

  app "Omnesis.app"
end
