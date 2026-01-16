# PinFlow

PinFlow 是一款原生 macOS 工具，允许用户将交互式小组件（便签、待办、计时器、相框）"钉" 在桌面上。

## 功能特性

- 📝 **便签** - 快速记录想法和笔记
- ✅ **待办** - 管理任务列表
- ⏱ **计时器** - 专注倒计时工具
- 🖼 **相框** - 在桌面上展示图片

## 技术栈

- **SwiftUI** - 现代化 UI 框架
- **SwiftData** - 数据持久化
- **AppKit** - macOS 原生窗口管理
- **macOS 13.0+** - 最低系统要求

## 项目结构

```
PinFlow/
├── Models/              # SwiftData 数据模型
├── Views/               # SwiftUI 视图
│   ├── Components/      # 可复用组件
│   ├── Widgets/         # 4个核心组件视图
│   └── MenuBar/         # 菜单栏相关视图
├── ViewModels/          # 视图模型（预留）
├── Services/            # 业务逻辑服务
│   ├── WindowManager/   # 窗口管理
│   └── WidgetFactory/  # 组件工厂
└── Utils/               # 工具类
    ├── Extensions/      # Swift 扩展
    └── Modifiers/       # SwiftUI Modifiers
```

## 设置说明

### 1. 在 Xcode 中创建项目

1. 打开 Xcode，创建新的 macOS App 项目
2. 选择 SwiftUI + App 生命周期
3. 设置 Bundle Identifier: `com.pinflow.app`
4. 设置最低部署目标: macOS 13.0 (Ventura)

### 2. 配置 Info.plist

在 `Info.plist` 中添加以下配置：

```xml
<key>LSUIElement</key>
<true/>
<key>NSHighResolutionCapable</key>
<true/>
<key>NSSupportsAutomaticGraphicsSwitching</key>
<true/>
```

### 3. 添加文件到项目

将所有 `PinFlow/` 目录下的文件添加到 Xcode 项目中。

### 4. 配置应用入口

确保 `PinFlowApp.swift` 是应用的入口文件（使用 `@main` 标记）。

## 设计规范

详细的设计规范请参考 [DESIGN_SPEC.md](./DESIGN_SPEC.md)

## 开发计划

详细的开发计划请参考 [IMPLEMENTATION_PLAN.md](./IMPLEMENTATION_PLAN.md)

## 许可证

MIT License

