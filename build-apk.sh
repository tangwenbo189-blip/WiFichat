#!/bin/bash

echo "======================================"
echo "MeshChat APK 构建脚本"
echo "======================================"
echo ""

# 检查 Java
if ! command -v java &> /dev/null; then
    echo "[错误] 未找到 Java，请先安装 JDK 17"
    exit 1
fi

echo "[1/4] 正在清理..."
rm -rf app/build

echo "[2/4] 正在下载 Gradle Wrapper..."
if [ ! -f "gradle/wrapper/gradle-wrapper.jar" ]; then
    mkdir -p gradle/wrapper
    curl -L -o "gradle/wrapper/gradle-wrapper.jar" \
        "https://raw.githubusercontent.com/gradle/gradle/v8.5.0/gradle/wrapper/gradle-wrapper.jar"
fi

echo "[3/4] 正在构建 APK..."
./gradlew assembleRelease --no-daemon

if [ $? -ne 0 ]; then
    echo ""
    echo "[错误] 构建失败！"
    exit 1
fi

echo "[4/4] 构建完成！"
echo ""
echo "APK 位置: app/build/outputs/apk/release/app-release.apk"

echo ""
echo "======================================"
echo "构建成功！"
echo "======================================"
