# MeshChat APK 构建指南

## 系统要求

- Windows 10/11 或 Linux/macOS
- JDK 17 或更高版本
- Android Studio Hedgehog (2023.1.1) 或更高版本
- 至少 4GB 可用磁盘空间

## 方法一：使用 Android Studio（推荐）

### 步骤 1：安装 Android Studio
1. 访问 https://developer.android.com/studio
2. 下载并安装 Android Studio
3. 首次启动时安装 Android SDK 34

### 步骤 2：打开项目
1. 打开 Android Studio
2. 选择 "Open an existing project"
3. 选择 `C:\Users\EK\Desktop\区块链手机` 文件夹
4. 等待 Gradle 同步完成（首次可能需要 5-10 分钟下载依赖）

### 步骤 3：构建 APK
1. 菜单栏选择 `Build` → `Generate Signed Bundle / APK...`
2. 选择 `APK`，点击 `Next`
3. 如果没有密钥库，点击 `Create new...` 创建一个
4. 填写密钥信息，点击 `Next`
5. 选择 `release` 构建类型
6. 点击 `Finish`

APK 将生成在：`app/release/app-release.apk`

## 方法二：命令行构建

### Windows

```batch
:: 1. 设置 JAVA_HOME 环境变量（如果未设置）
set JAVA_HOME=C:\Program Files\Java\jdk-17
set PATH=%JAVA_HOME%\bin;%PATH%

:: 2. 设置 ANDROID_HOME（如果未设置）
set ANDROID_HOME=C:\Users\%USERNAME%\AppData\Local\Android\Sdk
set PATH=%ANDROID_HOME%\cmdline-tools\latest\bin;%PATH%

:: 3. 进入项目目录
cd C:\Users\EK\Desktop\区块链手机

:: 4. 构建 Release APK
gradlew.bat assembleRelease
```

### Linux/Mac

```bash
# 1. 设置环境变量
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk
export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin

# 2. 进入项目目录
cd ~/Desktop/区块链手机

# 3. 构建 Release APK
./gradlew assembleRelease
```

## 输出位置

构建成功后，APK 文件位于：
```
app/build/outputs/apk/release/app-release.apk
```

## 安装到手机

### 方法 1：ADB 安装
```bash
adb install app/build/outputs/apk/release/app-release.apk
```

### 方法 2：手动安装
1. 将 APK 复制到手机
2. 在手机上打开文件管理器
3. 点击 APK 文件安装
4. 允许安装未知来源应用

## 常见问题

### Q1: Gradle 同步失败
**解决**：检查网络连接，确保可以访问 `https://services.gradle.org` 和 Maven 仓库

### Q2: 缺少 SDK
**解决**：在 Android Studio 中打开 SDK Manager，安装：
- Android SDK 34
- Android SDK Build-Tools 34
- Android SDK Platform-Tools

### Q3: 内存不足
**解决**：在 `gradle.properties` 中增加内存配置：
```properties
org.gradle.jvmargs=-Xmx4096m -Dfile.encoding=UTF-8
```

### Q4: 签名错误
**解决**：首次构建需要使用调试签名，或创建发布签名密钥：
```bash
keytool -genkey -v -keystore my-key.keystore -alias meshchat -keyalg RSA -keysize 2048 -validity 10000
```

## 项目结构说明

```
区块链手机/
├── app/src/main/java/com/meshchat/app/
│   ├── crypto/          # AES-128 + RSA 加密模块
│   ├── mesh/            # P2P 网络通信层
│   │   ├── WiFiDirectManager.kt    # WiFi Direct
│   │   ├── BluetoothManager.kt     # 蓝牙 BLE
│   │   ├── LanNetworkManager.kt    # 局域网/热点
│   │   ├── MobileNetworkManager.kt # 移动网络
│   │   └── MeshNetworkManager.kt   # Mesh 路由核心
│   ├── agent/           # AI Agent 接口
│   ├── store/           # 本地数据存储
│   ├── service/         # 前台服务
│   ├── ui/              # Jetpack Compose UI
│   └── MeshChatApplication.kt
├── build-apk.bat        # Windows 构建脚本
├── build-apk.sh         # Linux/Mac 构建脚本
├── README.md            # 项目说明
└── BUILD_INSTRUCTIONS.md # 本文件
```

## 功能特性

- 🔒 **AES-128 端对端加密** - 只有接收人能解密
- 🌐 **Mesh 网络** - 手机即基站，多跳中继
- 📡 **多协议支持** - WiFi Direct / 蓝牙 / 热点 / 移动网络
- 🤖 **AI Agent** - 支持 CLAW AI 指令通信

## 技术支持

如有问题，请检查：
1. Android Studio 和 SDK 是否正确安装
2. JAVA_HOME 环境变量是否设置
3. 网络连接是否正常（首次构建需要下载依赖）
