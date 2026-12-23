cask "netmaster" do
  arch arm: "arm64", intel: "x86_64"
  version "1.0.0-beta.1"
  sha256 arm: "b0531b18ddf0bca433ee01fd01055833ecd35675a37b07ed10a1e5161cce1ee6",
         intel: "5396bddafbb6e55716b1b39d4713a0c552692304670dd7c02c5a9d365756e11b"

  url "https://github.com/bo-qian/NetMaster/releases/download/macos-v#{version}/NetMaster-macOS-#{arch}.dmg"
  name "NetMaster"
  desc "Shanghai University campus network assistant"
  homepage "https://github.com/bo-qian/NetMaster"

  postflight_steps do
    if_path_exists "startup.plist", base: :temp do
      copy "startup.plist", "#{Dir.home}/Library/LaunchAgents/io.github.bo-qian.NetMaster.plist", source_base: :temp
    end
    if_path_exists "running", base: :temp do
      run "#{Dir.home}/.netmaster/ctl.sh", args: ["resume"]
    end
  end

  installer script: {
    executable: "NetMaster.app/Contents/Resources/setup/install.sh",
    sudo: false,
  }

  uninstall_preflight_steps do
    run "/bin/bash", args: ["-c", 'if /bin/launchctl print "gui/$UID/io.github.bo-qian.NetMaster" >/dev/null 2>&1; then touch "$1"; fi', "netmaster", "{{temp}}/running"]
    if_path_exists "#{Dir.home}/Library/LaunchAgents/io.github.bo-qian.NetMaster.plist" do
      copy "#{Dir.home}/Library/LaunchAgents/io.github.bo-qian.NetMaster.plist", "startup.plist", target_base: :temp
    end
  end

  uninstall script: {
    executable: "NetMaster.app/Contents/Resources/setup/uninstall.sh",
    args: ["--keep-data"],
    sudo: false,
  }
end
