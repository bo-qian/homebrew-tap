cask "netmaster" do
  version "1.0.0-beta.3"
  sha256 "24372762e7bfee44349dfb2d27bd0a83db8dd0c8b85c79273e881ada8f4d1f6a"

  url "https://codeload.github.com/bo-qian/NetMaster/tar.gz/refs/tags/macos-v#{version}"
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
    executable: "/bin/bash",
    args: ["#{staged_path}/NetMaster-macos-v#{version}/macos/install.sh"],
    sudo: false,
  }

  uninstall_preflight_steps do
    run "/bin/bash", args: ["-c", 'if /bin/launchctl print "gui/$UID/io.github.bo-qian.NetMaster" >/dev/null 2>&1; then touch "$1"; fi', "netmaster", "{{temp}}/running"]
    if_path_exists "#{Dir.home}/Library/LaunchAgents/io.github.bo-qian.NetMaster.plist" do
      copy "#{Dir.home}/Library/LaunchAgents/io.github.bo-qian.NetMaster.plist", "startup.plist", target_base: :temp
    end
  end

  uninstall script: {
    executable: "/bin/bash",
    args: ["#{staged_path}/NetMaster-macos-v#{version}/macos/uninstall.sh", "--keep-data"],
    sudo: false,
  }
end
