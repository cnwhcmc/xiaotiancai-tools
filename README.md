# 小天才 Z6 附带代码文件合集

> **声明：本仓库中的代码、脚本和文档均由 AI（豆包）编写或整理，属于实验性质，未经人工逐行审查。使用前请自行备份、自行承担风险。**

给小天才 Z6 手表折腾时用到/写的一些杂项文件，集中放在这里方便自己以后翻。

## 内容

### 1. `z6tools.zip`（`xtc-magisk-busybox/`）—— 面具缺失文件补全包

给阉割版 Magisk（面具 20.4）补上缺失的运行组件，让模块安装脚本能正常跑起来。

| 文件 | 说明 |
|---|---|
| `busybox` | 32 位 ARM 静态编译的 BusyBox（约 1.4 MB） |
| `util_functions.sh` | Magisk 20.4 的通用工具函数脚本 |
| `install.sh` | 一键复制脚本 |

用法（手机/手表已 root）：

```sh
# 把 zip 解压到 /data/local/tmp/z6tools
su -c 'sh /data/local/tmp/z6tools/install.sh'
```

脚本会把 `busybox` 和 `util_functions.sh` 复制到 `/data/adb/magisk/`，给 busybox 建好 `unzip / awk / sed ...` 等软链接，最后打印版本和 applet 数量。看到 `DONE` 即完成。

### 2. `SwipeOff-XTCXP模块.zip`（`SwipeOff/`）—— 右滑不退出 Xposed 模块

包名 `com.swipeoff`，版本 1.0，一个 Xposed 模块：

- 屏蔽窗口层的「右滑退出」手势；
- 重映射电源键：单击返回上一级、双击返回桌面、长按保持系统关机菜单；
- 熄屏时电源键交还系统，正常点亮屏幕。

需要 root + Xposed 框架（LSPosed / EdXposed 等），安装后在框架管理器里勾选模块并重启。

压缩包里有 v1 ~ v4 和 final 共 5 个 APK，签名一致可覆盖安装。**推荐用 `SwipeOff-v4.apk`**（`final` 为 v3 系列定稿，v4 在其基础上修正了熄屏行为）。

详细原理、版本记录和源码见单独仓库：[cnwhcmc/xiaotiancai-swipeoff](https://github.com/cnwhcmc/xiaotiancai-swipeoff)

## 说明

- 所有东西都是给自用小天才 Z6 折腾的，不保证适配其他型号或其他系统版本。
- 改系统文件有变砖风险，操作前请自己备份。
- 更多规矩没有，自己看着用。