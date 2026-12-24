cask "omnesis" do
  arch arm: "arm64", intel: "x64"

  version "0.10.4"
  sha256 arm:   "e0aff2cd18846079bc2906eaeac637cc8e109621d50deabaa09248f157731dd4",
         intel: "c7515a7ebf5eb500dfbf0245cff355586d6cc9b9bce86226e79ff52902a1e49f"

  url "https://github.com/omnesis-dev/Omnesis/releases/download/v0.10.4/Omnesis-#{version}-macos-#{arch}.dmg"
  name "Omnesis"
  desc "Search your private library"
  homepage "https://omnesis.dev"

  auto_updates true

  app "Omnesis.app"
end
