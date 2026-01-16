#!/bin/bash
# 💡 vic-diary RPM 打包脚本
# 用途: 将 vic-diary deb 包转换为适用于 Fedora 43 的 RPM 包
# 作者: yyt <yytcjx@gmail.com>
# 日期: 2026-01-16

set -e  # 💡 遇到错误立即退出

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "🔧 vic-diary RPM 打包工具"
echo "========================="
echo ""

# 清理旧的构建目录
if [ -d "vic-diary-rpm-build" ]; then
    echo "🧹 清理旧的构建目录..."
    rm -rf vic-diary-rpm-build
fi

# 检查 deb 包是否存在
if [ ! -f "vic-diary_1.6.0_amd64.deb" ]; then
    echo "❌ 错误: 找不到 vic-diary_1.6.0_amd64.deb 文件"
    exit 1
fi

echo "📦 提取 deb 包内容..."
mkdir -p vic-diary-rpm-build/vic-diary-extracted-fixed
dpkg-deb -x vic-diary_1.6.0_amd64.deb vic-diary-rpm-build/vic-diary-extracted

echo "🔄 调整文件结构..."
cp -a vic-diary-rpm-build/vic-diary-extracted/* vic-diary-rpm-build/vic-diary-extracted-fixed/

# 💡 重命名中文目录为英文，避免兼容性问题
mv "vic-diary-rpm-build/vic-diary-extracted-fixed/opt/维克日记" \
   vic-diary-rpm-build/vic-diary-extracted-fixed/opt/vic-diary

# 💡 更新 desktop 文件中的路径
sed -i 's|/opt/维克日记/|/opt/vic-diary/|g' \
    vic-diary-rpm-build/vic-diary-extracted-fixed/usr/share/applications/vic-diary.desktop

echo "🔨 使用 fpm 生成 RPM 包..."
fpm -s dir -t rpm \
  -n vic-diary \
  -v 1.6.0 \
  --iteration 1.fc43 \
  --license "unknown" \
  --vendor "stevobm" \
  --maintainer "yyt <yytcjx@gmail.com>" \
  --url "https://github.com/vo-soft/vic-diary-releases" \
  --description "An elegant diary supported markdown - 一款设计优雅的日记软件，支持 Markdown" \
  --category "Utility" \
  -d "gtk3" \
  -d "libnotify" \
  -d "nss" \
  -d "libXScrnSaver" \
  -d "libXtst" \
  -d "xdg-utils" \
  -d "at-spi2-atk" \
  -d "libuuid" \
  -d "libsecret" \
  --architecture x86_64 \
  --rpm-compression xz \
  --rpm-os linux \
  -C vic-diary-rpm-build/vic-diary-extracted-fixed \
  opt usr

echo ""
echo "✅ RPM 包生成成功！"
echo ""
echo "📊 包信息:"
rpm -qip vic-diary-1.6.0-1.fc43.x86_64.rpm

echo ""
echo "📝 安装命令:"
echo "  sudo dnf install -y ./vic-diary-1.6.0-1.fc43.x86_64.rpm"
echo ""
echo "🧪 验证命令:"
echo "  desktop-file-validate /usr/share/applications/vic-diary.desktop"
echo "  /opt/vic-diary/vic-diary"
