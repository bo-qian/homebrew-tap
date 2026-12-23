# Bo Qian’s Homebrew Tap

## NetMaster · 上海大学校园网助手

当前提供 macOS 测试版。支持 Apple 芯片和 Intel，目标系统 macOS 13 及以上。应用采用临时签名，未经 Apple 公证。

```sh
brew install --cask bo-qian/tap/netmaster
```

新开终端运行 `netmaster`，按提示确认可信校园网并设置账号。校园网门户使用 HTTP，请仅在可信线路上操作。

```sh
brew update
brew upgrade --cask bo-qian/tap/netmaster
brew uninstall --cask bo-qian/tap/netmaster
```

卸载默认保留账号和配置。通过 Homebrew 安装后请使用 Homebrew 管理升级和卸载。若系统拦截，请参考 [NetMaster 安装指南](https://github.com/bo-qian/NetMaster/blob/main/macos/README.md) 中的源码安装方式。
