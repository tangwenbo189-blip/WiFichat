# MeshChat - 去中心化 P2P 即时通讯

一款无需服务器的去中心化即时通讯 APP，支持 WiFi Direct、蓝牙、热点、移动网络等多种 P2P 通信方式，实现端对端 AES-128 加密通信。

## 核心特性

### 🔒 安全加密
- **AES-128-CBC 端对端加密**：每条消息使用随机 IV
- **RSA-2048 密钥交换**：安全传输 AES 密钥
- **数字签名**：验证消息发送者身份
- **只有接收人** 能解密消息内容

### 🌐 Mesh 网络
- **多跳中继**：手机即基站，消息可经多跳转发到目标
- **自适应路由**：动态维护路由表，自动选择最优路径
- **去中心化**：无服务器，纯 P2P 通信

### 📡 多协议支持
| 协议 | 用途 |
|------|------|
| WiFi Direct | 点对点直连，无需路由器 |
| 蓝牙 BLE | 低功耗设备发现与通信 |
| 热点/LAN | 同网络内设备通信 |
| 移动网络 | 公网 IP 设备互联 |

### 🤖 AI Agent 接口
- 支持通过 Mesh 网络与 CLAW AI Agent 通信
- 指令格式：`/claw <命令> <内容>`
- 示例：`/claw chat 你好，请帮我分析这段代码`

## 技术架构

```
MeshChat/
├── crypto/          # 加密模块 (AES-128 + RSA)
├── mesh/            # 网络通信层
│   ├── WiFiDirectManager.kt
│   ├── BluetoothManager.kt
│   ├── LanNetworkManager.kt
│   ├── MobileNetworkManager.kt
│   └── MeshNetworkManager.kt  # 核心路由
├── agent/           # AI Agent 接口
├── store/           # 本地数据存储
├── service/         # 后台服务
└── ui/              # Jetpack Compose UI
```

## 构建 APK

### 环境要求
- Android Studio Hedgehog (2023.1.1) 或更高
- JDK 17
- Android SDK 34

### 构建步骤

```bash
# Windows
gradlew.bat assembleRelease

# Linux/Mac
./gradlew assembleRelease
```

APK 输出位置：`app/build/outputs/apk/release/app-release.apk`

### 安装
```bash
adb install app/build/outputs/apk/release/app-release.apk
```

## 使用说明

### 首次启动
1. 授予必要权限（位置、蓝牙、通知等）
2. 应用自动生成设备 ID 和密钥对
3. 进入"我的资料"查看公钥和二维码

### 添加联系人
- 通过 Mesh 网络自动发现附近设备
- 手动输入对方设备 ID 和公钥

### 发送消息
- 普通文本：直接输入发送
- AI 指令：输入 `/claw chat <内容>`

### 网络状态
- 顶部状态栏显示当前连接方式
- "网络状态"页面查看路由表和节点

## 安全说明

⚠️ **重要**：
- 私钥仅存储在本地设备，不会上传
- 首次连接需交换公钥完成握手
- 消息加密后即使被截获也无法解密
- 建议定期备份应用数据以防密钥丢失

## 开源协议

MIT License
