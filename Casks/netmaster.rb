cask "netmaster" do
  version "1.0.0-beta.2"
  sha256 "e82dcdf2ebec6eb899d3e4a756e1c3d66e054b8dacd4b312649f8f762c53c923"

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
