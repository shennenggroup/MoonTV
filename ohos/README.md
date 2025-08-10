# MoonTV 鸿蒙应用

这是 MoonTV 影视播放器的鸿蒙原生应用版本，基于 HarmonyOS 4.0 开发。

## 功能特性

- 🎬 **影视搜索**: 支持关键词搜索影视内容
- 📱 **原生播放**: 使用鸿蒙原生视频播放器
- 🎨 **现代化UI**: 基于 ArkUI 的响应式界面设计
- 🔍 **多源支持**: 可配置多个影视资源API
- 📺 **多设备支持**: 支持手机、平板、电视等设备

## 开发环境要求

- **DevEco Studio**: 4.0 或更高版本
- **HarmonyOS SDK**: API 9 或更高版本
- **Node.js**: 16.0 或更高版本
- **操作系统**: Windows 10/11, macOS 10.15+, Ubuntu 18.04+

## 快速开始

### 1. 克隆项目

```bash
git clone <your-repository-url>
cd ohos
```

### 2. 使用 DevEco Studio 打开项目

1. 启动 DevEco Studio
2. 选择 "Open" 或 "Import Project"
3. 选择项目根目录下的 `ohos` 文件夹
4. 等待项目同步完成

### 3. 配置签名

1. 在 DevEco Studio 中，选择 "File" → "Project Structure"
2. 选择 "Project" → "Signing Configs"
3. 点击 "Create" 创建新的签名配置
4. 配置您的开发者证书和密钥库

### 4. 运行应用

1. 连接鸿蒙设备或启动模拟器
2. 点击工具栏中的 "Run" 按钮
3. 选择目标设备
4. 等待应用安装和启动

## 项目结构

```
ohos/
├── AppScope/                    # 应用级配置
│   ├── app.json5              # 应用配置文件
│   └── resources/             # 应用级资源
├── entry/                      # 主模块
│   ├── src/main/
│   │   ├── ets/               # 源代码
│   │   │   ├── entryability/  # 入口能力
│   │   │   ├── pages/         # 页面组件
│   │   │   ├── models/        # 数据模型
│   │   │   ├── services/      # 业务服务
│   │   │   └── controllers/   # 控制器
│   │   ├── resources/         # 模块资源
│   │   └── module.json5       # 模块配置
│   └── build.gradle           # 模块构建配置
├── build-profile.json5         # 项目构建配置
└── hvigorfile.ts               # 构建脚本
```

## 核心组件

### 页面组件

- **Index.ets**: 主页面，包含搜索功能和影视列表
- **Player.ets**: 视频播放页面

### 服务类

- **MovieService**: 处理影视数据的搜索和获取
- **VideoController**: 控制视频播放器的行为

### 数据模型

- **Movie**: 影视信息的数据结构
- **Episode**: 剧集信息的数据结构

## 配置说明

### API 配置

在 `MovieService.ets` 中配置您的影视资源API：

```typescript
private baseUrl: string = 'https://your-api-domain.com';
private apiKey: string = 'your_api_key';
```

### 权限配置

应用需要以下权限：

- `ohos.permission.INTERNET`: 网络访问权限
- `ohos.permission.READ_MEDIA`: 媒体读取权限
- `ohos.permission.WRITE_MEDIA`: 媒体写入权限

## 构建和部署

### 构建调试版本

```bash
# 在 DevEco Studio 中
Build → Build Hap(s)/APP(s) → Build App(s)
```

### 构建发布版本

```bash
# 在 DevEco Studio 中
Build → Build Hap(s)/APP(s) → Build App(s)
# 选择 Release 构建类型
```

### 生成 HAP 包

构建完成后，HAP 包将位于：
```
entry/build/outputs/hap/debug/
entry/build/outputs/hap/release/
```

## 测试

### 单元测试

```bash
# 在 DevEco Studio 中
Run → Run 'Unit Tests'
```

### 设备测试

1. 连接真实设备
2. 在设备上安装应用
3. 测试各项功能

## 常见问题

### 1. 编译错误

- 确保 HarmonyOS SDK 版本正确
- 检查依赖库版本兼容性
- 清理项目缓存后重新构建

### 2. 运行时错误

- 检查设备权限设置
- 查看应用日志输出
- 确认网络连接正常

### 3. 性能问题

- 使用性能分析工具
- 优化图片和资源加载
- 减少不必要的重渲染

## 贡献指南

1. Fork 项目
2. 创建功能分支
3. 提交更改
4. 创建 Pull Request

## 许可证

本项目采用 MIT 许可证，详见 [LICENSE](../LICENSE) 文件。

## 联系方式

如有问题或建议，请通过以下方式联系：

- 提交 Issue
- 发送邮件
- 参与社区讨论

---

**注意**: 本应用仅供学习和研究使用，请遵守相关法律法规和版权规定。