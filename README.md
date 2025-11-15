# Ultralight 跨平台应用示例

这是一个使用 [Ultralight](https://ultralig.ht/) 构建的跨平台桌面应用示例，展示了如何使用 HTML/CSS/JavaScript 创建现代化的桌面应用程序。

## 特性

- 🚀 **跨平台支持**: Windows、macOS、Linux
- ⚡ **高性能**: 基于 GPU 加速的 Ultralight 渲染引擎
- 🎨 **现代化 UI**: 使用 HTML5、CSS3 和 JavaScript
- 🔄 **自动化构建**: GitHub Actions 自动化跨平台构建和发布
- 📦 **易于分发**: 自动打包为平台特定的安装包

## 项目结构

```
.
├── .github/
│   └── workflows/
│       └── build.yml          # GitHub Actions 构建配置
├── assets/                    # HTML/CSS/JS 资源
│   ├── index.html            # 主页面
│   ├── styles.css            # 样式表
│   └── script.js             # JavaScript 逻辑
├── scripts/                   # 打包脚本
│   ├── package-linux.sh
│   ├── package-macos.sh
│   └── package-windows.ps1
├── src/
│   └── main.cpp              # C++ 主程序
├── CMakeLists.txt            # CMake 构建配置
└── README.md
```

## 前置要求

### 开发环境

- CMake 3.15 或更高版本
- C++17 兼容的编译器
  - Windows: Visual Studio 2019 或更高版本
  - macOS: Xcode 11 或更高版本
  - Linux: GCC 7 或 Clang 6 或更高版本

### Ultralight SDK

下载对应平台的 Ultralight SDK:

```bash
# Linux
wget https://ultralight-sdk.sfo2.cdn.digitaloceanspaces.com/ultralight-sdk-1.3.0-linux-x64.7z
7z x ultralight-sdk-1.3.0-linux-x64.7z -oSDK

# macOS
wget https://ultralight-sdk.sfo2.cdn.digitaloceanspaces.com/ultralight-sdk-1.3.0-mac-x64.7z
7z x ultralight-sdk-1.3.0-mac-x64.7z -oSDK

# Windows (PowerShell)
Invoke-WebRequest -Uri "https://ultralight-sdk.sfo2.cdn.digitaloceanspaces.com/ultralight-sdk-1.3.0-win-x64.7z" -OutFile "ultralight-sdk.7z"
7z x ultralight-sdk.7z -oSDK
```

## 本地构建

### 通用步骤

```bash
# 1. 克隆仓库
git clone <your-repo-url>
cd cccc

# 2. 下载 Ultralight SDK (见上方说明)

# 3. 创建构建目录
mkdir build
cd build

# 4. 配置 CMake
cmake ..

# 5. 编译
cmake --build . --config Release
```

### 运行应用

```bash
# 在 build 目录中
./UltralightApp          # Linux/macOS
UltralightApp.exe        # Windows
```

## GitHub Actions 自动构建

本项目配置了 GitHub Actions，可以自动在三个平台上构建应用。

### 触发条件

- 推送到 `main` 或 `develop` 分支
- 创建 Pull Request
- 创建 Release
- 手动触发 (workflow_dispatch)

### 构建产物

每次构建会生成以下文件：

- `UltralightApp-linux-x64.tar.gz` - Linux 版本
- `UltralightApp-windows-x64.zip` - Windows 版本
- `UltralightApp-macos-x64.tar.gz` - macOS 版本

### 下载构建产物

1. 进入 GitHub 仓库的 **Actions** 标签页
2. 选择最新的成功构建
3. 在 **Artifacts** 部分下载对应平台的文件

### 发布 Release

创建 Git tag 并推送：

```bash
git tag v1.0.0
git push origin v1.0.0
```

然后在 GitHub 上创建 Release，构建产物会自动上传到 Release 页面。

## 手动打包

### Linux

```bash
./scripts/package-linux.sh 1.0.0
```

### macOS

```bash
./scripts/package-macos.sh 1.0.0
```

### Windows

```powershell
.\scripts\package-windows.ps1 -Version 1.0.0
```

## 开发指南

### 修改 UI

所有的 UI 代码都在 `assets/` 目录中：

- `index.html` - HTML 结构
- `styles.css` - 样式
- `script.js` - 交互逻辑

修改这些文件后，重新运行应用即可看到变化（无需重新编译 C++ 代码）。

### 修改 C++ 代码

C++ 代码位于 `src/main.cpp`，负责：

- 创建应用窗口
- 加载 HTML 内容
- 处理 JavaScript 回调（如需要）

修改后需要重新编译：

```bash
cd build
cmake --build . --config Release
```

### 添加 JavaScript 绑定

在 `src/main.cpp` 的 `OnWindowObjectReady` 方法中可以绑定 C++ 函数到 JavaScript：

```cpp
virtual void OnWindowObjectReady(ultralight::View* caller, ...) override {
    // 绑定 C++ 函数到 JavaScript
    JSContextRef ctx = caller->LockJSContext()->ctx();
    // 添加你的绑定代码
    caller->UnlockJSContext();
}
```

## 故障排除

### Linux 上的图形库错误

如果遇到 OpenGL 或 X11 相关错误，安装以下依赖：

```bash
sudo apt-get install libgl1-mesa-dev libglu1-mesa-dev libx11-dev
```

### macOS 上的权限问题

首次运行可能需要在系统设置中允许应用运行：

```
系统偏好设置 > 安全性与隐私 > 通用 > 允许运行
```

### Windows 上找不到 DLL

确保 Ultralight SDK 的 DLL 文件在可执行文件同一目录。

## 许可证

本示例项目使用 MIT 许可证。

Ultralight 框架本身有自己的许可证：
- 非商业使用免费
- 年收入 < $100K 的独立开发者商业使用免费
- 其他情况请查看 [Ultralight 许可证](https://ultralig.ht/#pricing)

## 资源链接

- [Ultralight 官网](https://ultralig.ht/)
- [Ultralight 文档](https://docs.ultralig.ht/)
- [Ultralight GitHub](https://github.com/ultralight-ux/Ultralight)
- [示例项目](https://github.com/ultralight-ux/Ultralight-API-Samples)

## 贡献

欢迎提交 Issue 和 Pull Request！

## 联系方式

如有问题，请在 GitHub 上提交 Issue。
