# Bo Qian’s Homebrew Tap

## NetMaster · 上海大学校园网助手

当前提供 macOS 测试版。支持 Apple 芯片和 Intel，目标系统 macOS 13 及以上。Homebrew 校验标签源码包后在本机编译，使用本地签名。需 Python 3.9 及以上和带 Swift 的 Xcode 或 Apple 命令行工具。缺少工具时先运行 `xcode-select --install`。

```sh
brew install --cask bo-qian/tap/netmaster
```

新开终端运行 `netmaster`，在主页按 [4] 配置账号，按 [5] → [6] 确认可信校园网。校园网门户使用 HTTP，请仅在可信线路上操作。

```sh
brew update
brew upgrade --cask bo-qian/tap/netmaster
brew uninstall --cask bo-qian/tap/netmaster
```

卸载默认保留账号和配置。通过 Homebrew 安装后请使用 Homebrew 管理升级和卸载。若系统拦截，请参考 [NetMaster 安装指南](https://github.com/bo-qian/NetMaster/blob/main/macos/README.md) 中的源码安装方式。
