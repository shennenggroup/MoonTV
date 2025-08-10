# MoonTV 从 Next.js 到鸿蒙应用迁移指南

本指南将帮助您将原有的 Next.js 版本的 MoonTV 项目迁移到鸿蒙原生应用。

## 迁移概述

### 原始项目特性
- **框架**: Next.js 14 + React 18
- **样式**: Tailwind CSS
- **语言**: TypeScript
- **部署**: Vercel, Docker, Cloudflare
- **功能**: 影视搜索、在线播放、收藏同步等

### 目标平台特性
- **框架**: HarmonyOS 4.0 + ArkUI
- **语言**: ArkTS (TypeScript 的超集)
- **部署**: 鸿蒙应用商店、本地安装
- **功能**: 保持核心功能，适配鸿蒙生态

## 迁移步骤

### 1. 环境准备

#### 安装 DevEco Studio
```bash
# 下载并安装 DevEco Studio 4.0+
# 地址: https://developer.harmonyos.com/cn/develop/deveco-studio/
```

#### 安装 HarmonyOS SDK
1. 打开 DevEco Studio
2. 进入 Settings → Appearance & Behavior → System Settings → HarmonyOS SDK
3. 下载并安装 API 9 或更高版本

#### 配置开发环境
```bash
# 确保 Node.js 版本 >= 16.0
node --version

# 安装鸿蒙开发工具
npm install -g @ohos/cli
```

### 2. 项目结构迁移

#### 创建鸿蒙项目结构
```
ohos/
├── AppScope/                    # 应用级配置
├── entry/                       # 主模块
│   ├── src/main/
│   │   ├── ets/                # 源代码 (对应 src/)
│   │   ├── resources/          # 资源文件
│   │   └── module.json5        # 模块配置
│   └── build.gradle            # 构建配置
├── build-profile.json5          # 项目构建配置
└── hvigorfile.ts               # 构建脚本
```

#### 文件对应关系
| Next.js 文件 | 鸿蒙应用文件 | 说明 |
|-------------|-------------|------|
| `src/pages/` | `entry/src/main/ets/pages/` | 页面组件 |
| `src/components/` | `entry/src/main/ets/components/` | 可复用组件 |
| `src/services/` | `entry/src/main/ets/services/` | 业务服务 |
| `src/models/` | `entry/src/main/ets/models/` | 数据模型 |
| `src/utils/` | `entry/src/main/ets/utils/` | 工具函数 |
| `public/` | `entry/src/main/resources/` | 静态资源 |

### 3. 代码迁移

#### 3.1 组件迁移

**Next.js 组件**:
```tsx
import React, { useState, useEffect } from 'react';

export default function SearchBar({ onSearch }) {
  const [keyword, setKeyword] = useState('');
  
  return (
    <input
      value={keyword}
      onChange={(e) => setKeyword(e.target.value)}
      placeholder="搜索影视剧..."
    />
  );
}
```

**鸿蒙应用组件**:
```ts
import { SearchBar, Text } from '@kit.ArkUI';

@Component
struct SearchBar {
  @State keyword: string = '';
  
  build() {
    SearchBar({ 
      placeholder: '搜索影视剧...', 
      value: this.keyword 
    })
      .onChange((value: string) => {
        this.keyword = value;
      })
  }
}
```

#### 3.2 状态管理迁移

**Next.js 状态管理**:
```tsx
const [movies, setMovies] = useState([]);
const [loading, setLoading] = useState(false);

useEffect(() => {
  fetchMovies();
}, []);
```

**鸿蒙应用状态管理**:
```ts
@State movies: Movie[] = [];
@State loading: boolean = false;

aboutToAppear() {
  this.fetchMovies();
}
```

#### 3.3 网络请求迁移

**Next.js 网络请求**:
```tsx
const response = await fetch('/api/search', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({ keyword })
});
```

**鸿蒙应用网络请求**:
```ts
import http from '@kit.NetworkKit';

const response = await http.request('/api/search', {
  method: http.RequestMethod.POST,
  header: { 'Content-Type': 'application/json' },
  extraData: JSON.stringify({ keyword })
});
```

#### 3.4 样式迁移

**Tailwind CSS**:
```tsx
<div className="flex items-center justify-between p-4 bg-white rounded-lg shadow">
  <h2 className="text-xl font-bold text-gray-900">标题</h2>
</div>
```

**ArkUI 样式**:
```ts
Row() {
  Text('标题')
    .fontSize(20)
    .fontWeight(FontWeight.Bold)
    .fontColor('#111827')
}
.width('100%')
.height(80)
.justifyContent(FlexAlign.SpaceBetween)
.padding(16)
.backgroundColor(Color.White)
.borderRadius(8)
.shadow({ radius: 4, color: '#00000020', offsetX: 0, offsetY: 2 })
```

### 4. 功能适配

#### 4.1 视频播放器

**Next.js 播放器**:
```tsx
import ArtPlayer from 'artplayer';

const player = new ArtPlayer({
  container: '.artplayer-app',
  url: movie.playUrl,
  title: movie.title
});
```

**鸿蒙应用播放器**:
```ts
import { Video } from '@kit.ArkUI';
import { VideoController } from '../controllers/VideoController';

Video({
  src: movie.playUrl,
  controller: this.videoController
})
  .width('100%')
  .height('60%')
```

#### 4.2 数据存储

**Next.js 存储**:
```tsx
// localStorage
localStorage.setItem('favorites', JSON.stringify(favorites));

// Redis (通过 API)
await fetch('/api/favorites', {
  method: 'POST',
  body: JSON.stringify({ movieId, action: 'add' })
});
```

**鸿蒙应用存储**:
```ts
import preferences from '@kit.DataPreferencesKit';

// 本地存储
await preferences.put('favorites', JSON.stringify(favorites));

// 云端存储 (通过 HTTP API)
const response = await http.request('/api/favorites', {
  method: http.RequestMethod.POST,
  extraData: JSON.stringify({ movieId, action: 'add' })
});
```

### 5. 配置迁移

#### 5.1 环境变量

**Next.js 环境变量**:
```env
NEXT_PUBLIC_API_URL=https://api.example.com
NEXT_PUBLIC_API_KEY=your_api_key
```

**鸿蒙应用配置**:
```ts
// 在 MovieService.ets 中
private baseUrl: string = 'https://api.example.com';
private apiKey: string = 'your_api_key';
```

#### 5.2 路由配置

**Next.js 路由**:
```tsx
// pages/search.tsx
export default function SearchPage() { ... }

// 动态路由
// pages/movie/[id].tsx
export default function MoviePage({ params }) { ... }
```

**鸿蒙应用路由**:
```ts
// 在 module.json5 中配置页面
"pages": "$profile:main_pages"

// 页面跳转
router.pushUrl({
  url: 'pages/Player',
  params: { movieId: '123' }
});
```

### 6. 测试和调试

#### 6.1 单元测试

**Next.js 测试**:
```tsx
import { render, screen } from '@testing-library/react';
import SearchBar from '../components/SearchBar';

test('renders search input', () => {
  render(<SearchBar onSearch={jest.fn()} />);
  expect(screen.getByPlaceholderText('搜索影视剧...')).toBeInTheDocument();
});
```

**鸿蒙应用测试**:
```ts
import { describe, it, expect } from '@ohos/hypium';

describe('SearchBar', () => {
  it('should render search input', () => {
    // 鸿蒙应用测试实现
  });
});
```

#### 6.2 调试工具

- **DevEco Studio**: 内置调试器
- **HiLog**: 日志输出
- **性能分析**: 内置性能分析工具

### 7. 构建和部署

#### 7.1 构建配置

**Next.js 构建**:
```json
{
  "scripts": {
    "build": "next build",
    "start": "next start"
  }
}
```

**鸿蒙应用构建**:
```bash
# 在 DevEco Studio 中
Build → Build Hap(s)/APP(s) → Build App(s)
```

#### 7.2 部署方式

**Next.js 部署**:
- Vercel
- Docker
- Cloudflare Pages

**鸿蒙应用部署**:
- 鸿蒙应用商店
- 本地 HAP 包安装
- 企业分发

## 迁移检查清单

### 功能完整性
- [ ] 影视搜索功能
- [ ] 视频播放功能
- [ ] 收藏管理功能
- [ ] 播放历史记录
- [ ] 用户设置功能

### 技术适配
- [ ] 组件迁移完成
- [ ] 状态管理适配
- [ ] 网络请求适配
- [ ] 样式系统适配
- [ ] 路由系统适配

### 性能优化
- [ ] 图片懒加载
- [ ] 列表虚拟化
- [ ] 缓存策略
- [ ] 内存管理

### 用户体验
- [ ] 响应式布局
- [ ] 加载状态
- [ ] 错误处理
- [ ] 无障碍支持

## 常见问题和解决方案

### 1. 编译错误
**问题**: 鸿蒙应用编译失败
**解决**: 检查 SDK 版本、依赖配置、语法错误

### 2. 运行时错误
**问题**: 应用启动后崩溃
**解决**: 检查权限配置、资源文件、API 调用

### 3. 性能问题
**问题**: 应用运行缓慢
**解决**: 优化渲染逻辑、减少重绘、使用懒加载

### 4. 兼容性问题
**问题**: 在不同设备上表现不一致
**解决**: 使用响应式设计、测试多种设备

## 总结

通过本迁移指南，您可以将 MoonTV 从 Next.js 版本成功迁移到鸿蒙原生应用。迁移过程中需要注意：

1. **架构差异**: 理解 ArkUI 和 React 的差异
2. **API 适配**: 使用鸿蒙原生 API 替代 Web API
3. **性能优化**: 充分利用鸿蒙系统的性能优势
4. **用户体验**: 保持原有功能的同时，适配鸿蒙生态

迁移完成后，您将拥有一个功能完整、性能优异的鸿蒙原生应用，为用户提供更好的观影体验。