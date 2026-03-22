@echo off
chcp 65001 >nul
echo ======================================
echo MeshChat APK 构建脚本
echo ======================================
echo.

:: 检查 Java
java -version >nul 2>&1
if errorlevel 1 (
    echo [错误] 未找到 Java，请先安装 JDK 17
    pause
    exit /b 1
)

echo [1/4] 正在清理...
if exist "app\build" rmdir /s /q "app\build"

echo [2/4] 正在下载 Gradle Wrapper...
if not exist "gradle\wrapper\gradle-wrapper.jar" (
    curl -L -o "gradle\wrapper\gradle-wrapper.jar" "https://raw.githubusercontent.com/gradle/gradle/v8.5.0/gradle/wrapper/gradle-wrapper.jar"
)

echo [3/4] 正在构建 APK...
call gradlew.bat assembleRelease --no-daemon

if errorlevel 1 (
    echo.
    echo [错误] 构建失败！
    pause
    exit /b 1
)

echo [4/4] 构建完成！
echo.
echo APK 位置: app\build\outputs\apk\release\app-release.apk

:: 复制到桌面
echo 正在复制到桌面...
if not exist "%USERPROFILE%\Desktop\区块链手机" mkdir "%USERPROFILE%\Desktop\区块链手机"
copy /Y "app\build\outputs\apk\release\app-release.apk" "%USERPROFILE%\Desktop\区块链手机\MeshChat.apk"

echo.
echo ======================================
echo 构建成功！
echo APK 已保存到: %USERPROFILE%\Desktop\区块链手机\MeshChat.apk
echo ======================================
pause
