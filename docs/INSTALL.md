# 安装与校验

## 1. 下载

```bash
curl -L -O https://github.com/<OWNER>/<REPO>/raw/main/dist/Dolphy-Enhanced-3.6-enhanced.apk
```

或直接点仓库里的 `dist/Dolphy-Enhanced-3.6-enhanced.apk` → `Download`。

## 2. 校验

```bash
sha256sum Dolphy-Enhanced-3.6-enhanced.apk
```

期望值：

```
f992280915b33eed14eb9842d1c020f4da829f7c8c1642f622f96b49112a9c8b
```

不匹配就不要安装。

## 3. 安装

```bash
adb install -r Dolphy-Enhanced-3.6-enhanced.apk
```

手动安装：文件管理器点开 APK → 允许「安装未知应用」→ 安装。

### 常见报错

| 报错 | 原因 | 处理 |
| --- | --- | --- |
| `INSTALL_FAILED_UPDATE_INCOMPATIBLE` | 已装同包名但签名不同（例如自己编的 debug 包） | 先卸载旧版：`adb uninstall com.droid.dolphy`，再装 |
| `INSTALL_FAILED_VERSION_DOWNGRADE` | 已装版本号更高 | `adb install -r -d ...` |
| `INSTALL_FAILED_INSUFFICIENT_STORAGE` | 空间不足 | 清理后重试，安装需约 120 MB 临时空间 |
| `INSTALL_PARSE_FAILED_NO_CERTIFICATES` | 文件下载不完整 | 重新下载并核对 SHA-256 |

## 4. 首次启动

1. 阅读并接受使用边界提示（仅限自有或已授权测试的设备与网络）。
2. 按需授予蓝牙、定位、Wi-Fi、NFC、相机、麦克风权限；拒绝时对应模块不可用，其余功能正常。
3. 需要 Root / Shizuku 的模块会在进入时检测并提示。

## 5. 卸载干净

```bash
adb uninstall com.droid.dolphy
```

卸载会同时清除插件、导入的字典与自定义遥控。
