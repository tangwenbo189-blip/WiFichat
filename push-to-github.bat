@echo off
chcp 65001 >nul
echo ==========================================
echo    MeshChat - GitHub 上传助手
echo ==========================================
echo.

REM 检查是否输入了GitHub用户名
if "%~1"=="" (
    echo 用法: push-to-github.bat [你的GitHub用户名]
    echo 示例: push-to-github.bat zhangsan
    echo.
    pause
    exit /b 1
)

set GITHUB_USER=%~1
set REPO_NAME=MeshChat

echo [1/5] 正在初始化 Git 仓库...
git init

echo.
echo [2/5] 正在添加所有文件...
git add .

echo.
echo [3/5] 正在提交代码...
git commit -m "Initial commit - MeshChat P2P Messenger with Mesh Network"

echo.
echo [4/5] 正在关联远程仓库...
git remote remove origin 2>nul
git remote add origin https://github.com/%GITHUB_USER%/%REPO_NAME%.git

echo.
echo [5/5] 正在推送到 GitHub...
git branch -M main
git push -u origin main

if %ERRORLEVEL% == 0 (
    echo.
    echo ==========================================
    echo    ✅ 上传成功！
    echo ==========================================
    echo.
    echo 接下来：
    echo 1. 访问 https://github.com/%GITHUB_USER%/%REPO_NAME%
    echo 2. 点击 "Actions" 标签查看构建状态
    echo 3. 等待 3-5 分钟后下载 APK
    echo.
    echo 详细指南请查看 GITHUB_BUILD_GUIDE.md
) else (
    echo.
    echo ==========================================
    echo    ❌ 上传失败
    echo ==========================================
    echo.
    echo 可能的原因：
    echo - GitHub 仓库不存在，请先创建仓库
    echo - 网络连接问题
    echo - Git 未安装
    echo.
    echo 请检查错误信息后重试
)

echo.
pause
