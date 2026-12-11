# 3.6-enhanced

构建信息取自 APK 自身（`META-INF/com/android/build/gradle/app-metadata.properties`、`aapt dump badging`、`apksigner verify`）。

| 项 | 值 |
| --- | --- |
| 应用名 | Dolphy Enhanced |
| 包名 | `com.droid.dolphy` |
| versionName | `3.6-enhanced` |
| versionCode | `36` |
| minSdk | 26（Android 8.0） |
| targetSdk / compileSdk | 36（Android 16） |
| ABI | arm64-v8a、armeabi-v7a |
| 构建工具 | AGP 8.9.1 |
| 内嵌运行时 | Python 3.11（Chaquopy） |
| dex 数量 | 3 |
| 条目数 | 4196 个文件 |
| APK 大小 | 40,376,398 B |
| 签名方案 | APK Signature Scheme v2（无 v1/v3/v4） |
| 签名者 | `CN=camzzz, OU=Dolphy Enhanced, O=Dolphy Enhanced, L=Paris, C=FR` |
| 证书 SHA-256 | `f4cb5e8e48afb39d23eef3d9ed45f094a5d81d053c121117508981ed03d10bcf` |
| 密钥 | RSA 2048 |

## 与上游的差异（APK 内可见部分）

- 应用名与启动器标签为 `Dolphy Enhanced`，含 16 种完整语言包。
- IR 遥控库改为可下载资源包（APK 体积从约 63 MB 降到约 38 MB）。
- 新增 NFC/RFID 卡片数据库、OUI 厂商查询、AI 模块生成器、Dolphy Python 插件系统（`.dolphyplugin` 单文件）、Root 检测与 Shizuku 集成。
- 保留 GPL v3 署名：`Based on the original Dolphy by unvoiddd — GPL v3`、`Enhanced by camzzz`。
