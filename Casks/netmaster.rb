cask "netmaster" do
  arch arm: "arm64", intel: "x86_64"
  version "1.0.0-beta.1"
  sha256 arm: "b0531b18ddf0bca433ee01fd01055833ecd35675a37b07ed10a1e5161cce1ee6",
         intel: "5396bddafbb6e55716b1b39d4713a0c552692304670dd7c02c5a9d365756e11b"

  url "https://github.com/bo-qian/NetMaster/releases/download/macos-v#{version}/NetMaster-macOS-#{arch}.dmg"
  name "NetMaster"
  desc "Shanghai University campus network assistant"
  homepage "https://github.com/bo-qian/NetMaster"

  installer script: {
    executable: "NetMaster.app/Contents/Resources/setup/install.sh",
    sudo: false,
  }
  uninstall script: {
    executable: "NetMaster.app/Contents/Resources/setup/uninstall.sh",
    args: ["--keep-data"],
    sudo: false,
  }
end
