# Dolphy Enhanced 3.6 — APK 分发仓库

[![APK](https://img.shields.io/badge/APK-3.6--enhanced-3DDC84?logo=android&logoColor=white)](#下载)
[![Size](https://img.shields.io/badge/size-38.5%20MiB-informational)](#下载)
[![minSdk](https://img.shields.io/badge/minSdk-26-blue)](#兼容性)
[![Licence](https://img.shields.io/badge/licence-GPL--3.0-orange)](LICENSE)

本仓库只做一件事：**分发 `Dolphy Enhanced 3.6` 的已签名 APK**，并给出可核对的校验值和安装说明。

- 应用包名：`com.droid.dolphy`
- 版本：`versionName 3.6-enhanced` / `versionCode 36`
- 构建：AGP 8.9.1、compileSdk 36、targetSdk 36、minSdk 26、Python 3.11（Chaquopy）
- 上游：Dolphy Enhanced，原作者 `unvoiddd`，增强版作者 `camzzz`，GNU GPL v3

---

## 下载

**推荐：从 Release 下载**（不经过 git，速度最快）

```bash
curl -LO https://github.com/jiebei2363/Dolphy-Enhanced/releases/download/v3.6-enhanced/Dolphy-Enhanced-3.6-enhanced.apk
```

| 位置 | 大小 | SHA-256 |
| --- | --- | --- |
| [Release `v3.6-enhanced`](https://github.com/jiebei2363/Dolphy-Enhanced/releases/tag/v3.6-enhanced) | 40,376,398 B（38.5 MiB） | `f992280915b33eed14eb9842d1c020f4da829f7c8c1642f622f96b49112a9c8b` |
| [`dist/Dolphy-Enhanced-3.6-enhanced.apk`](dist/Dolphy-Enhanced-3.6-enhanced.apk)（仓库内镜像） | 40,376,398 B（38.5 MiB） | 同上 |

> `dist/` 里是同一份文件的 git 镜像，`git clone` 会连带下载 40 MB；只想装机走 Release 直链即可。

校验方式：

```bash
sha256sum Dolphy-Enhanced-3.6-enhanced.apk
# 期望：f992280915b33eed14eb9842d1c020f4da829f7c8c1642f622f96b49112a9c8b
```

签名信息（v2 方案，单签名者）：

```
CN=camzzz, OU=Dolphy Enhanced, O=Dolphy Enhanced, L=Paris, C=FR
证书 SHA-256: f4cb5e8e48afb39d23eef3d9ed45f094a5d81d053c121117508981ed03d10bcf
证书 SHA-1  : 5f7f37b3aa615d4c90e2d3ae65e96d21c40af6e4
密钥算法    : RSA 2048
```

---

## 安装

```bash
# 手机端（同版本升级，保留数据）
adb install -r Dolphy-Enhanced-3.6-enhanced.apk

# 首次安装或需要降级/覆盖异常时
adb install -r -d Dolphy-Enhanced-3.6-enhanced.apk

# 只看签名与包信息，不安装
apksigner verify --print-certs Dolphy-Enhanced-3.6-enhanced.apk
aapt dump badging Dolphy-Enhanced-3.6-enhanced.apk | head -1
```

手动安装：把 APK 拷到手机，用文件管理器点开 → 允许「安装未知应用」→ 安装。
从其他签名来源（例如自行编译的 debug 包）切换过来时，需要先卸载旧版本，否则会报 `INSTALL_FAILED_UPDATE_INCOMPATIBLE`。

---

## 兼容性

- Android 8.0（API 26）及以上；targetSdk 36，Android 16 上可用。
- ABI：`arm64-v8a`、`armeabi-v7a`（无 x86，模拟器需 arm 镜像）。
- 需要蓝牙 / 蓝牙扫描 / 定位 / Wi-Fi / NFC / 相机 / 麦克风等权限；不授予时对应模块不可用，主界面仍可打开。
- 部分模块需要 Root 或 Shizuku（ARP 嗅探、门户页、MIFARE 密钥爆破、UART 桥等），其余模块无需 Root。

---

## 模块一览（按功能域）

| 域 | 模块 |
| --- | --- |
| BLE | BLE 扫描、BLE Spam（Apple / Android / Windows / Samsung 配对请求）、自定义 Spam 模式、BLE Spam 探测器、BLE 智能家居、BLE 聊天 |
| Bluetooth | 经典蓝牙配对洪泛、BT 名称仿冒、BT Jammer、BT-Audio 劫持、Bond Spam、BlueDucky、HID 键盘/鼠标模拟（Bad HID） |
| Wi-Fi | 网络扫描、设备发现、Wi-Fi DoS、密码爆破（内置/导入/生成字典）、WPS、门户页（ARP 欺骗 + 嗅探，需 Root）、Wi-Fi 打印（IPP） |
| NFC / RFID | 标签读写与擦除、标签模拟、NFC Forum Type 4 URL 模拟、NFC 音频仿冒、卡片数据库（MIFARE / NTAG / DESFire / EMV / FeliCa / iCLASS 等约 37 类）、门禁与对讲机密钥爆破（需 Root） |
| IR | Flipper-IRDB 遥控库、TV 遥控库、自定义 `.ir` 导入、IR Jammer、外部 USB-C IR 模块、TV Be Gone |
| 硬件 | Bad USB / DuckyScript、USB HID gadget、Flipper Zero 脚本、UART 桥（需 Root） |
| 网络工具 | LAN 扫描、端口扫描、Bonjour/DNS-SD、ONVIF / IP 摄像头探测、路由器默认口令、OUI 厂商查询、子网计算 |
| 其他 | QR 工具与音频仿冒、电动滑板车扫描（小米/九段）、SmartTV Cast（Chromecast / DIAL / DLNA / UPnP）、Flipper 字体 |
| 扩展 | Dolphy Python 插件系统（`.dolphyplugin`，单文件，可用蓝牙/Wi-Fi/NFC/IR/USB/Root/Shizuku/Shell 与 Android API）、AI 模块生成器（OpenAI 兼容接口） |

界面语言 16 种：English、Русский、Français、Español、Deutsch、Italiano、Português、Türkçe、Українська、Polski、العربية、हिन्दी、Bahasa Indonesia、中文、日本語、한국어。

---

## 使用边界

这是一个无线协议与硬件模拟的研究/教学工具。仅在你拥有的设备和你被明确授权测试的网络上使用。对第三方设备或网络进行干扰、拦截、仿冒，在多数国家属于违法行为。仓库内不含任何针对具体目标的配置、密钥或数据。

---

## 许可证

GNU General Public License v3.0，全文见 [LICENSE](LICENSE)。
上游 Dolphy 作者 `unvoiddd`，增强版作者 `camzzz`。本仓库仅为二进制分发，未修改 APK 内容；按 GPL v3 要求保留原作者署名与许可证全文。
