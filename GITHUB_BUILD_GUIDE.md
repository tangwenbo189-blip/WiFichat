# 🚀 GitHub Actions 在线构建 APK 指南

## 概述

使用 GitHub Actions 完全免费在线构建 MeshChat APK，无需安装 Android Studio！

---

## 📋 前置条件

1. **GitHub 账号**（免费注册）
2. **项目代码**（已准备好）

---

## 🛠️ 步骤一：创建 GitHub 仓库

### 1. 登录 GitHub
访问 https://github.com 并登录

### 2. 创建新仓库
- 点击右上角 **+** → **New repository**
- 仓库名称：`MeshChat`（或其他你喜欢的名字）
- 选择 **Public**（公开仓库免费无限制）
- 勾选 **Add a README file**
- 点击 **Create repository**

---

## 📤 步骤二：上传项目代码

### 方法一：使用 Git 命令行

```bash
# 1. 进入项目目录
cd "C:\Users\EK\Desktop\区块链手机"

# 2. 初始化 Git 仓库
git init

# 3. 添加所有文件
git add .

# 4. 提交
git commit -m "Initial commit - MeshChat P2P Messenger"

# 5. 关联远程仓库（将 YOUR_USERNAME 替换为你的 GitHub 用户名）
git remote add origin https://github.com/YOUR_USERNAME/MeshChat.git

# 6. 推送代码
git push -u origin main
```

### 方法二：使用 GitHub Desktop（图形界面）

1. 下载安装 [GitHub Desktop](https://desktop.github.com/)
2. 打开 GitHub Desktop → **File** → **Add local repository**
3. 选择 `C:\Users\EK\Desktop\区块链手机` 文件夹
4. 点击 **Publish repository**
5. 输入仓库名，点击 **Publish**

### 方法三：直接网页上传

1. 在 GitHub 仓库页面点击 **Add file** → **Upload files**
2. 将项目文件夹压缩成 ZIP
3. 拖拽上传 ZIP 文件
4. 点击 **Commit changes**

---

## ⚙️ 步骤三：GitHub Actions 自动构建

### 1. 确认工作流文件

确保你的仓库中有这个文件：
```
.github/workflows/build-apk.yml
```

这个文件已经包含在项目中，会自动触发构建。

### 2. 触发构建

推送代码后，GitHub Actions 会自动开始构建。你也可以手动触发：

1. 进入仓库页面
2. 点击 **Actions** 标签
3. 选择 **Build APK** 工作流
4. 点击 **Run workflow** → **Run workflow**

---

## 📥 步骤四：下载 APK

### 1. 等待构建完成

构建通常需要 **3-5 分钟**。你可以在 Actions 页面看到进度。

### 2. 下载 APK 文件

构建成功后：

1. 点击最新的工作流运行记录
2. 滚动到页面底部的 **Artifacts** 区域
3. 下载以下文件：
   - **MeshChat-Debug-APK** - 调试版本（推荐测试用）
   - **MeshChat-Release-APK** - 发布版本（未签名）

### 3. 安装到手机

- 将下载的 APK 传输到安卓手机
- 在手机上点击安装
- 可能需要开启 "允许安装未知来源应用"

---

## 🔐 签名 APK（可选）

如果要发布到应用商店，需要对 APK 签名：

### 1. 生成密钥库

```bash
keytool -genkey -v -keystore meshchat.keystore -alias meshchat -keyalg RSA -keysize 2048 -validity 10000
```

### 2. 签名 APK

```bash
jarsigner -verbose -sigalg SHA1withRSA -digestalg SHA1 -keystore meshchat.keystore app-release-unsigned.apk meshchat
```

### 3. 优化 APK

```bash
zipalign -v 4 app-release-unsigned.apk MeshChat-signed.apk
```

---

## 📝 注意事项

| 项目 | 说明 |
|------|------|
| 构建时间 | 3-5 分钟 |
| 免费额度 | 公开仓库无限制 |
| 产物保留 | 30 天 |
| 构建环境 | Ubuntu + JDK 17 + Android SDK 34 |

---

## 🆘 常见问题

### Q: 构建失败怎么办？
A: 检查 Actions 日志，常见原因：
- Gradle 版本不兼容
- 依赖库下载失败
- 代码编译错误

### Q: 如何更新应用？
A: 修改代码后重新推送，Actions 会自动重新构建。

### Q: 可以自定义构建配置吗？
A: 可以！编辑 `.github/workflows/build-apk.yml` 文件。

---

## 🎉 完成！

按照以上步骤，你就可以完全免费在线生成 MeshChat APK 了！

有任何问题，请查看 GitHub Actions 的详细日志进行排查。
