cask "omnesis" do
  arch arm: "arm64", intel: "x64"

  version "0.10.3"
  sha256 arm:   "ae8996b72171f924613a889a20fc795b57dd90f408f7a6cf4a9e5fa46578e6f1",
         intel: "659823256e8b9110edfafeea334c13b33434a99ec5018c0144637336a0f0a579"

  url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.3/Omnesis-#{version}-macos-#{arch}.dmg"
  name "Omnesis"
  desc "Search your private library"
  homepage "https://omnesis.dev"

  auto_updates true

  app "Omnesis.app"
end
