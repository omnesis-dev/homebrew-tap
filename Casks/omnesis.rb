cask "omnesis" do
  arch arm: "arm64", intel: "x64"

  version "0.10.6"
  sha256 arm:   "a9a6c004d1373a7523f97c760d82ddc280ce4417caf943dbff8dbc75ce929f18",
         intel: "b20506d832701f05d3a86ff0428dccf4ddc8c928897b62ba44d13b14fcc6b7f4"

  url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.6/Omnesis-#{version}-macos-#{arch}.dmg"
  name "Omnesis"
  desc "Search your private library"
  homepage "https://omnesis.dev"

  auto_updates true

  app "Omnesis.app"
end
