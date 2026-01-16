# vic-diary Fedora RPM 打包

> **维克日记** - 一款设计优雅的日记软件，支持 Markdown 语法  
> 本 RPM 包基于官方 Debian 包转换，适配 Fedora 43 系统

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Platform: Fedora 43](https://img.shields.io/badge/Platform-Fedora%2043-blue.svg)](https://fedoraproject.org/)
[![Arch: x86_64](https://img.shields.io/badge/Arch-x86__64-green.svg)](https://github.com/vo-soft/vic-diary-releases)

---

## 📋 目录

- [项目说明](#项目说明)
- [软件特性](#软件特性)
- [打包说明](#打包说明)
- [系统要求](#系统要求)
- [安装指南](#安装指南)
- [使用方法](#使用方法)
- [重新打包](#重新打包)
- [故障排除](#故障排除)
- [技术细节](#技术细节)
- [许可证](#许可证)
- [致谢](#致谢)

---

## 项目说明

### 关于本项目

本项目将官方发布的 **vic-diary** Debian 包（`.deb`）转换为适用于 **Fedora 43** 的 RPM 包（`.rpm`）。

**原始软件**：

- **名称**：维克日记 (vic-diary)
- **版本**：1.6.0
- **作者**：stevobm
- **官网**：<https://vic-diary.netlify.app/>
- **GitHub**：<https://github.com/vo-soft/vic-diary-releases>
- **许可证**：MIT License

**打包版本**：

- **包名**：vic-diary-1.6.0-1.fc43.x86_64.rpm
- **打包者**：yyt (SMLYFM) <yytcjx@gmail.com>
- **打包日期**：2026-01-16
- **目标系统**：Fedora 43 (Workstation Edition)

> ⚠️ **重要声明**: 本 RPM 包仅供**个人学习研究**使用，严格遵循原软件的 MIT 许可证。打包过程未修改原软件核心功能，仅调整了文件路径以适配 Fedora 系统。

---

## 软件特性

vic-diary 是一款功能丰富的本地日记应用：

- 🎨 **简洁界面** - 一目了然的用户界面，开箱即用无需复杂配置
- 📝 **Markdown 支持** - 完整支持 Markdown 语法输入，实时预览渲染效果
- 📊 **表格编辑** - 可视化表格编辑器，方便录入结构化信息
- 🖼️ **图片管理** - 支持本地图片插入、拖拽和粘贴
- 🔒 **隐私保护** - 可选密码登录，保护日记内容隐私
- 📁 **批量操作** - 按目录批量管理日记（删除、移动等）
- 💾 **本地存储** - 所有数据纯本地保存，无云端安全风险
- 🖥️ **跨平台** - 支持 Windows、macOS、Linux 多个系统

---

## 打包说明

### 打包方法

本 RPM 包通过以下流程创建：

1. **源包提取** - 从官方 `.deb` 包中提取程序文件
2. **路径适配** - 将中文路径 `/opt/维克日记/` 重命名为 `/opt/vic-diary/`
3. **依赖映射** - 将 Debian 依赖包名映射为 Fedora 等价包
4. **fpm 转换** - 使用 fpm 工具将目录结构打包为 RPM
5. **验证测试** - 完整的安装、功能和文件验证

### 主要改动

| 项目 | 原 Debian 包 | Fedora RPM 包 |
|------|-------------|--------------|
| 安装路径 | `/opt/维克日记/` | `/opt/vic-diary/` |
| 桌面文件路径 | `Exec="/opt/维克日记/..."` | `Exec="/opt/vic-diary/..."` |
| 依赖包名 | `libgtk-3-0`, `libnss3` 等 | `gtk3`, `nss` 等 |
| 包格式 | `.deb` (dpkg) | `.rpm` (dnf/yum) |
| 压缩格式 | xz | xz |

> 💡 **路径更改原因**: 中文路径可能在某些终端环境和脚本中导致编码问题，改为英文路径提升兼容性和可维护性。

---

## 系统要求

### 操作系统

- **Fedora 43** (Workstation Edition) - 主要测试环境
- 理论上兼容 Fedora 42/44，但未测试

### 硬件架构

- **x86_64** (AMD64) - 仅支持 64 位系统

### 运行时依赖

以下依赖会在使用 `dnf install` 时自动安装：

| 依赖包 | 用途 |
|--------|------|
| `gtk3` | GTK 3 图形界面库 |
| `libnotify` | 桌面通知功能 |
| `nss` | 网络安全服务（SSL/TLS） |
| `libXScrnSaver` | X11 屏幕保护扩展 |
| `libXtst` | X11 输入模拟（键盘/鼠标事件） |
| `xdg-utils` | XDG 桌面集成工具 |
| `at-spi2-atk` | 辅助功能工具包 |
| `libuuid` | UUID 生成库 |
| `libsecret` | 密钥存储库（GNOME Keyring） |

> ✅ **依赖验证**: 所有依赖在 Fedora 43 官方仓库中默认可用，无需添加第三方源。

---

## 安装指南

### 方法 1: 使用 dnf 安装（推荐）

```bash
# 进入下载目录
cd /home/yyt/Downloads/vic

# 使用 dnf 安装（自动处理依赖）
sudo dnf install -y ./vic-diary-1.6.0-1.fc43.x86_64.rpm
```

**优点**:

- 自动解析并安装所有依赖
- 更新系统包管理数据库
- 支持使用 `dnf remove` 卸载

### 方法 2: 使用 rpm 安装

```bash
# 使用 rpm 直接安装
sudo rpm -ivh vic-diary-1.6.0-1.fc43.x86_64.rpm
```

**注意**: 如果提示缺少依赖，需手动安装依赖包后重试。

### 验证安装

```bash
# 查询已安装的包
rpm -q vic-diary

# 预期输出:
# vic-diary-1.6.0-1.fc43.x86_64
```

---

## 使用方法

### 启动应用

#### 1. 从应用菜单启动（推荐）

1. 按 `Super` 键（或点击 GNOME Activities）
2. 在搜索框输入 "维克日记" 或 "vic-diary"
3. 点击应用图标启动

#### 2. 命令行启动

```bash
# 直接运行可执行文件
/opt/vic-diary/vic-diary

# 或使用桌面文件启动
gtk-launch vic-diary
```

### 文件位置

安装后的文件分布：

```
/opt/vic-diary/                    # 程序主目录
├── vic-diary                       # 主可执行文件 (156 MB)
├── resources/                      # 应用资源文件
├── locales/                        # 多语言支持文件 (93 种语言)
├── libffmpeg.so                    # FFmpeg 媒体库
├── libGLESv2.so                    # OpenGL ES 库
└── LICENSE.electron.txt            # Electron 许可证

/usr/share/applications/           # 桌面集成
└── vic-diary.desktop              # 桌面快捷方式文件

/usr/share/icons/hicolor/          # 应用图标
└── 512x512/apps/vic-diary.png     # 512x512 PNG 图标
```

### 卸载方法

#### 使用 dnf 卸载（推荐）

```bash
sudo dnf remove -y vic-diary
```

#### 使用 rpm 卸载

```bash
sudo rpm -e vic-diary
```

#### 验证卸载

```bash
# 检查程序是否已移除
rpm -q vic-diary
# 预期输出: package vic-diary is not installed

# 检查文件是否清理
ls -d /opt/vic-diary 2>/dev/null
# 预期输出: 无 (No such file or directory)
```

---

## 重新打包

### 使用自动化脚本

本项目提供了 `build-rpm.sh` 自动化打包脚本：

```bash
cd /home/yyt/Downloads/vic
chmod +x build-rpm.sh
./build-rpm.sh
```

**脚本执行流程**：

1. 清理旧的构建目录
2. 检查 `vic-diary_1.6.0_amd64.deb` 是否存在
3. 提取 deb 包内容
4. 重命名中文目录 → 英文目录
5. 更新 `.desktop` 文件中的路径引用
6. 调用 fpm 生成 RPM 包
7. 显示包信息和安装命令

### 手动打包步骤

如果你需要自定义打包过程：

#### 1. 准备工作目录

```bash
mkdir -p vic-diary-rpm-build/vic-diary-extracted-fixed
```

#### 2. 提取 deb 包

```bash
dpkg-deb -x vic-diary_1.6.0_amd64.deb vic-diary-rpm-build/vic-diary-extracted
```

#### 3. 调整文件结构

```bash
# 复制文件到最终目录
cp -a vic-diary-rpm-build/vic-diary-extracted/* \
      vic-diary-rpm-build/vic-diary-extracted-fixed/

# 重命名中文目录
mv "vic-diary-rpm-build/vic-diary-extracted-fixed/opt/维克日记" \
   vic-diary-rpm-build/vic-diary-extracted-fixed/opt/vic-diary

# 更新 desktop 文件路径
sed -i 's|/opt/维克日记/|/opt/vic-diary/|g' \
    vic-diary-rpm-build/vic-diary-extracted-fixed/usr/share/applications/vic-diary.desktop
```

#### 4. 使用 fpm 生成 RPM

```bash
fpm -s dir -t rpm \
  -n vic-diary \
  -v 1.6.0 \
  --iteration 1.fc43 \
  --license "MIT" \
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
```

#### 5. 验证生成的包

```bash
# 查看包信息
rpm -qip vic-diary-1.6.0-1.fc43.x86_64.rpm

# 列出包内文件
rpm -qlp vic-diary-1.6.0-1.fc43.x86_64.rpm

# 检查依赖声明
rpm -qRp vic-diary-1.6.0-1.fc43.x86_64.rpm
```

---

## 故障排除

### 问题 1: 图标不显示

**现象**: 应用菜单中图标为默认占位符

**解决方案**:

```bash
sudo gtk-update-icon-cache /usr/share/icons/hicolor/
```

### 问题 2: 应用菜单找不到快捷方式

**现象**: 搜索 "维克日记" 无结果

**解决方案**:

```bash
# 更新桌面数据库
sudo update-desktop-database /usr/share/applications/

# 验证桌面文件语法
desktop-file-validate /usr/share/applications/vic-diary.desktop
```

### 问题 3: 启动失败或闪退

**排查步骤**:

1. **检查依赖完整性**:

```bash
rpm -qR vic-diary
```

1. **检查动态链接库**:

```bash
ldd /opt/vic-diary/vic-diary | grep "not found"
```

1. **从终端启动查看错误**:

```bash
/opt/vic-diary/vic-diary
# 观察终端输出的错误信息
```

### 问题 4: 中文路径遗留问题

如果你之前手动安装过使用中文路径的版本：

```bash
# 删除旧的中文路径目录
sudo rm -rf "/opt/维克日记"

# 重新安装 RPM 包
sudo dnf reinstall -y ./vic-diary-1.6.0-1.fc43.x86_64.rpm
```

### 问题 5: Wayland 显示问题

如果在 Wayland 下遇到显示异常：

```bash
# 尝试使用 X11 后端运行
GDK_BACKEND=x11 /opt/vic-diary/vic-diary
```

---

## 技术细节

### 打包工具链

| 工具 | 版本 | 用途 |
|------|------|------|
| `fpm` | 1.15.1+ | 跨格式包管理器（deb→rpm 转换） |
| `dpkg-deb` | 系统自带 | Debian 包解析工具 |
| `rpm-build` | 4.19+ | RPM 包构建工具 |
| `desktop-file-utils` | 系统自带 | 桌面文件验证 |

### Electron 应用架构

vic-diary 基于 Electron 框架构建：

- **Electron 版本**: 根据 `LICENSE.electron.txt` 显示为 Electron 官方许可证
- **Chromium 引擎**: 内嵌 Chromium 浏览器引擎
- **Node.js 运行时**: 集成 Node.js 后端能力
- **跨平台**: 单一代码库支持多操作系统

### 文件系统标准 (FHS)

本 RPM 包符合 Linux FHS (Filesystem Hierarchy Standard)：

| 路径 | 用途 | 标准 |
|------|------|------|
| `/opt/vic-diary/` | 第三方应用程序主目录 | FHS 3.0 `/opt` |
| `/usr/share/applications/` | 桌面文件 | XDG Desktop Entry Specification |
| `/usr/share/icons/hicolor/` | 应用图标 | XDG Icon Theme Specification |

### 依赖映射详解

#### Debian → Fedora 包名对照

```
libgtk-3-0       → gtk3              (GTK+ 3.x 库)
libnotify4       → libnotify         (版本后缀差异)
libnss3          → nss               (Fedora 直接使用主包名)
libxss1          → libXScrnSaver     (X11 库命名约定)
libxtst6         → libXtst           (X11 库命名约定)
libatspi2.0-0    → at-spi2-atk       (辅助功能栈)
libuuid1         → libuuid           (版本后缀差异)
libsecret-1-0    → libsecret         (版本后缀差异)
libappindicator3-1 → libayatana-appindicator-gtk3 (Ayatana 项目分支)
```

### 包签名（可选）

如需为 RPM 包添加 GPG 签名：

```bash
# 导入或创建 GPG 密钥
gpg --list-keys

# 对 RPM 包签名
rpm --addsign vic-diary-1.6.0-1.fc43.x86_64.rpm

# 验证签名
rpm --checksig vic-diary-1.6.0-1.fc43.x86_64.rpm
```

---

## 许可证

### 原软件许可证

vic-diary 原软件采用 **MIT License**：

```
MIT License

Copyright (c) 2024 stevobm

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

### 打包协议

本 RPM 打包项目同样遵循 **MIT License**，并额外声明：

> ⚠️ **重要**: 本 RPM 包**仅供个人学习研究使用**，不得用于商业用途。打包过程未修改原软件的任何功能代码，仅进行了以下适配性调整：
>
> 1. 文件路径调整（中文路径 → 英文路径）
> 2. 桌面文件路径引用更新
> 3. 依赖包名映射（Debian → Fedora）
> 4. 包格式转换（.deb → .rpm）
>
> 如需商业使用或二次分发，请直接联系原作者 **stevobm** 获取授权。

### 第三方许可证

vic-diary 包含的第三方组件许可证：

- **Electron**: MIT License (见 `/opt/vic-diary/LICENSE.electron.txt`)
- **Chromium**: BSD-style licenses (见 `/opt/vic-diary/LICENSES.chromium.html`)

---

## 致谢

### 原软件作者

- **作者**: stevobm
- **项目**: vic-diary (维克日记)
- **官网**: <https://vic-diary.netlify.app/>
- **GitHub**: <https://github.com/vo-soft/vic-diary-releases>

### 打包工具

- **fpm** - Effing Package Management by Jordan Sissel
- **Fedora Project** - 提供优秀的 Linux 发行版
- **Electron** - 跨平台桌面应用框架

### 打包者

- **打包者**: yyt (SMLYFM)
- **邮箱**: <yytcjx@gmail.com>
- **系统**: Fedora 43 Workstation (GNOME 49, Wayland)
- **硬件**: AMD Ryzen 5 6600H, AMD Radeon 680M

---

## 相关链接

### 官方资源

- [vic-diary 官网](https://vic-diary.netlify.app/)
- [GitHub 官方仓库](https://github.com/vo-soft/vic-diary-releases)
- [Gitee 镜像](https://gitee.com/vo-soft/vic-diary-release)

### 下载地址

- [WorkDrive](https://workdrive.zohopublic.com.cn/folder/qwvtha87ad103ba6444dbbad0c22c7de74137?layout=list) - 推荐，包含所有架构版本
- [GitHub Releases](https://github.com/vo-soft/vic-diary-releases/releases) - 全部历史版本
- [百度网盘](https://pan.baidu.com/s/1t_JIbcJ_ZPK5D9o0NLJpDQ?pwd=7k2p) - 提取码: 7k2p

### 技术参考

- [Fedora Packaging Guidelines](https://docs.fedoraproject.org/en-US/packaging-guidelines/)
- [FPM Documentation](https://fpm.readthedocs.io/)
- [Filesystem Hierarchy Standard](https://refspecs.linuxfoundation.org/FHS_3.0/fhs/index.html)
- [XDG Desktop Entry Specification](https://specifications.freedesktop.org/desktop-entry-spec/latest/)

---

## 更新日志

### v1.6.0-1.fc43 (2026-01-16)

**首次发布** - Fedora 43 RPM 包

**变更内容**:

- 🎯 将官方 Debian 包成功转换为 Fedora RPM 格式
- 🔄 解决中文路径兼容性问题（`/opt/维克日记/` → `/opt/vic-diary/`）
- ✅ 完整映射所有 Debian 依赖到 Fedora 包名
- 📦 使用 xz 压缩，优化包大小（68 MB）
- 🧪 通过完整的安装、功能和桌面集成验证
- 📝 提供自动化打包脚本和详细文档

**测试环境**:

- Fedora 43 Workstation Edition
- GNOME 49 (Wayland)
- AMD Ryzen 5 6600H + AMD Radeon 680M

**已知问题**: 无

---

<div align="center">

**🌟 享受你的日记之旅！Happy Journaling! ✍️**

Made with ❤️ for Fedora users

</div>
