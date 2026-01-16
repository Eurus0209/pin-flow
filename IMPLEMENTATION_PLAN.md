# PinFlow 实施路线图

本文档将 PinFlow 的开发过程拆解为可执行的步骤，每个步骤都标记为可勾选的任务项。

## 阶段一：项目初始化 (Phase 1: Project Setup)

### 1.1 Xcode 项目创建
- [ ] 创建新的 macOS App 项目，选择 SwiftUI + App 生命周期
- [ ] 设置 Bundle Identifier: `com.pinflow.app` (或自定义)
- [ ] 设置最低部署目标: macOS 13.0 (Ventura) - 支持 SwiftUI 最新特性
- [ ] 配置项目名称和显示名称: "PinFlow"

### 1.2 Info.plist 配置
- [ ] 配置 `LSUIElement` 为 `true` - 隐藏 Dock 图标，仅显示菜单栏
- [ ] 配置 `NSHighResolutionCapable` 为 `true` - 支持 Retina 显示
- [ ] 配置 `NSSupportsAutomaticGraphicsSwitching` 为 `true` - 优化电池使用
- [ ] 添加应用图标资源 (16pt, 32pt, 128pt, 256pt, 512pt, 1024pt)

### 1.3 权限设置
- [ ] 在 `Info.plist` 中添加屏幕录制权限说明 (`NSScreenCaptureDescription`)
- [ ] 在 `Info.plist` 中添加辅助功能权限说明 (`NSAppleEventsUsageDescription`)
- [ ] 实现权限请求逻辑 (用于窗口置顶功能)
- [ ] 实现权限状态检查和用户引导

### 1.4 SwiftData 模型定义
- [ ] 创建 `Widget` 基础模型 (抽象类或协议)
  - [ ] `id: UUID` - 唯一标识符
  - [ ] `type: WidgetType` - 组件类型枚举
  - [ ] `positionX: Double` - X 坐标
  - [ ] `positionY: Double` - Y 坐标
  - [ ] `width: Double` - 宽度
  - [ ] `height: Double` - 高度
  - [ ] `createdAt: Date` - 创建时间
  - [ ] `updatedAt: Date` - 更新时间
- [ ] 创建 `StickyNoteWidget` 模型 (继承或实现 Widget)
  - [ ] `content: String` - 文本内容
  - [ ] `fontSize: Double` - 字体大小 (可选)
  - [ ] `textColor: String` - 文本颜色 (可选)
- [ ] 创建 `TodoWidget` 模型
  - [ ] `title: String` - 标题 (可选)
  - [ ] `items: [TodoItem]` - 待办项列表
  - [ ] `TodoItem` 子模型: `id`, `text`, `isCompleted`, `createdAt`
- [ ] 创建 `TimerWidget` 模型
  - [ ] `duration: TimeInterval` - 预设时长 (秒)
  - [ ] `currentTime: TimeInterval` - 当前剩余时间
  - [ ] `isRunning: Bool` - 是否运行中
  - [ ] `timerType: TimerType` - 计时器类型 (专注/休息)
- [ ] 创建 `PhotoFrameWidget` 模型
  - [ ] `imagePath: String?` - 图片文件路径
  - [ ] `displayMode: DisplayMode` - 显示模式 (适应/填充)
- [ ] 配置 SwiftData ModelContainer
- [ ] 创建数据访问层 (Repository Pattern)
  - [ ] `WidgetRepository` - CRUD 操作
  - [ ] 实现查询、保存、删除方法

### 1.5 项目结构搭建
- [ ] 创建文件夹结构:
  ```
  PinFlow/
  ├── Models/          # SwiftData 模型
  ├── Views/           # SwiftUI 视图
  │   ├── Components/  # 可复用组件
  │   ├── Widgets/     # 4个核心组件视图
  │   └── MenuBar/     # 菜单栏相关视图
  ├── ViewModels/      # 视图模型
  ├── Services/        # 业务逻辑服务
  │   ├── WindowManager/  # 窗口管理
  │   └── WidgetFactory/  # 组件工厂
  ├── Utils/           # 工具类
  │   ├── Extensions/  # Swift 扩展
  │   └── Modifiers/   # SwiftUI Modifiers
  └── Resources/       # 资源文件
  ```
- [ ] 配置 Git 仓库和 `.gitignore`

## 阶段二：设计系统实现 (Phase 2: Design System)

### 2.1 颜色系统实现
- [ ] 创建 `Color+PinFlow.swift` 扩展文件
- [ ] 实现深色/浅色模式动态颜色
  - [ ] `pinFlowBackground` - 背景色
  - [ ] `pinFlowTextPrimary` - 主文本色
  - [ ] `pinFlowTextSecondary` - 次文本色
  - [ ] `pinFlowTextTertiary` - 辅助文本色
  - [ ] `pinFlowAccent` - 强调色
  - [ ] `pinFlowSuccess` - 成功色
  - [ ] `pinFlowWarning` - 警告色
  - [ ] `pinFlowError` - 错误色
  - [ ] `pinFlowHoverBackground` - 悬停背景色
  - [ ] `pinFlowBorder` - 边框色

### 2.2 字体系统实现
- [ ] 创建 `Font+PinFlow.swift` 扩展文件
- [ ] 定义字体样式常量:
  - [ ] `pinFlowH1` - 28pt, bold
  - [ ] `pinFlowH2` - 22pt, semibold
  - [ ] `pinFlowH3` - 17pt, semibold
  - [ ] `pinFlowBody` - 13pt, regular
  - [ ] `pinFlowBodySmall` - 11pt, regular
  - [ ] `pinFlowCaption` - 10pt, regular

### 2.3 间距系统实现
- [ ] 创建 `Spacing.swift` 常量文件
- [ ] 定义间距常量: `xs`, `s`, `m`, `l`, `xl`, `xxl`
- [ ] 创建 `View+Spacing.swift` 扩展，提供便捷的间距方法

### 2.4 毛玻璃效果 Modifier
- [ ] 创建 `View+GlassEffect.swift` 扩展文件
- [ ] 实现 `.glassEffect(material:opacity:blurRadius:)` Modifier
  - [ ] 支持 `.ultraThinMaterial`, `.thinMaterial`, `.regularMaterial`
  - [ ] 可配置不透明度和模糊半径
  - [ ] 自动添加边框和阴影
- [ ] 实现 `.glassCard()` Modifier - 标准卡片样式
- [ ] 实现 `.glassContainer()` Modifier - 主容器样式

### 2.5 圆角系统实现
- [ ] 创建 `CornerRadius.swift` 常量文件
- [ ] 定义圆角常量: `small`, `medium`, `large`, `xlarge`
- [ ] 创建 `View+RoundedCorners.swift` 扩展，提供便捷的圆角方法

### 2.6 阴影系统实现
- [ ] 创建 `View+Shadow.swift` 扩展文件
- [ ] 实现 `.pinFlowShadow(style:)` Modifier
  - [ ] `default` - 默认阴影
  - [ ] `hover` - 悬停阴影
  - [ ] `active` - 激活阴影
  - [ ] `none` - 无阴影

### 2.7 动画系统实现
- [ ] 创建 `Animation+PinFlow.swift` 扩展文件
- [ ] 定义标准动画常量:
  - [ ] `pinFlowQuick` - 0.15s, easeInOut
  - [ ] `pinFlowStandard` - 0.25s, easeInOut
  - [ ] `pinFlowSlow` - 0.4s, easeInOut
  - [ ] `pinFlowSpring` - spring animation
- [ ] 创建 `View+Animation.swift` 扩展，提供便捷的动画方法

## 阶段三：窗口引擎 (Phase 3: Window Engine)

### 3.1 窗口管理器基础架构
- [ ] 创建 `WindowManager.swift` 服务类
- [ ] 实现单例模式
- [ ] 创建窗口字典管理: `[UUID: NSWindow]`
- [ ] 实现窗口创建方法: `createWindow(for: Widget) -> NSWindow`

### 3.2 NSWindow 配置
- [ ] 配置窗口样式:
  - [ ] `.borderless` - 无边框窗口
  - [ ] `.nonactivatingPanel` - 不激活应用
  - [ ] `.hudWindow` - HUD 样式
- [ ] 设置窗口属性:
  - [ ] `isMovableByWindowBackground = true` - 可拖拽
  - [ ] `level = .floating` - 浮动层级
  - [ ] `collectionBehavior = [.canJoinAllSpaces, .stationary]` - 所有空间显示
  - [ ] `backgroundColor = .clear` - 透明背景
  - [ ] `hasShadow = true` - 启用阴影
  - [ ] `isOpaque = false` - 非不透明
  - [ ] `ignoresMouseEvents = false` - 响应鼠标事件

### 3.3 窗口位置管理
- [ ] 实现窗口位置设置: `setPosition(_:for:)`
- [ ] 实现窗口尺寸设置: `setSize(_:for:)`
- [ ] 实现窗口居中方法: `centerWindow(_:)`
- [ ] 实现窗口边界检测和限制
- [ ] 实现多显示器支持

### 3.4 窗口生命周期管理
- [ ] 实现窗口显示: `showWindow(_:)`
- [ ] 实现窗口隐藏: `hideWindow(_:)`
- [ ] 实现窗口关闭: `closeWindow(_:)`
- [ ] 实现窗口更新: `updateWindow(_:with:)`
- [ ] 监听窗口关闭事件，同步 SwiftData

### 3.5 窗口置顶功能
- [ ] 实现窗口置顶: `setAlwaysOnTop(_: Bool)`
- [ ] 处理权限请求 (如果需要)
- [ ] 实现窗口层级管理

### 3.6 窗口拖拽功能
- [ ] 实现窗口拖拽检测
- [ ] 实现拖拽开始/进行中/结束状态
- [ ] 实现拖拽时的视觉反馈 (缩放、阴影增强)
- [ ] 实现对齐辅助线 (可选，与其他窗口对齐)
- [ ] 保存拖拽后的位置到 SwiftData

### 3.7 窗口工厂模式
- [ ] 创建 `WidgetWindowFactory.swift`
- [ ] 实现 `createWindow(for: WidgetType) -> NSWindow` 方法
- [ ] 根据组件类型创建对应的窗口和视图
- [ ] 集成到 `WindowManager`

## 阶段四：通用组件开发 (Phase 4: Common Components)

### 4.1 悬浮容器组件
- [ ] 创建 `FloatingContainer.swift` 视图组件
- [ ] 实现操作栏 (Control Bar):
  - [ ] 关闭按钮
  - [ ] 移动/拖拽手柄
  - [ ] 设置按钮
- [ ] 实现悬停显示/隐藏逻辑
- [ ] 实现淡入淡出动画
- [ ] 集成毛玻璃效果
- [ ] 实现拖拽功能
- [ ] 实现点击外部区域关闭操作栏

### 4.2 操作栏按钮组件
- [ ] 创建 `ControlButton.swift` 可复用按钮组件
- [ ] 实现图标显示 (SF Symbols)
- [ ] 实现悬停效果
- [ ] 实现点击反馈动画
- [ ] 实现禁用状态

### 4.3 菜单栏组件
- [ ] 创建 `MenuBarView.swift` 主视图
- [ ] 实现菜单栏图标 (NSStatusBar)
- [ ] 实现点击图标弹出窗口
- [ ] 创建 `ComponentCenterView.swift` - 组件中心视图
  - [ ] 实现标题栏
  - [ ] 实现组件选择网格 (2列布局)
  - [ ] 实现组件列表
  - [ ] 实现底部操作栏
- [ ] 实现组件创建流程
- [ ] 实现组件删除功能

### 4.4 组件选择卡片
- [ ] 创建 `ComponentCard.swift` 组件
- [ ] 实现图标和标题显示
- [ ] 实现悬停放大效果
- [ ] 实现点击反馈
- [ ] 集成到组件中心

## 阶段五：核心组件开发 (Phase 5: Core Widgets)

### 5.1 便签组件 (Sticky Note)
- [ ] 创建 `StickyNoteView.swift`
- [ ] 实现文本编辑区域:
  - [ ] 使用 `TextEditor` 或自定义文本视图
  - [ ] 支持多行文本
  - [ ] 实现自动高度调整
  - [ ] 实现占位符文本
- [ ] 实现格式化工具栏:
  - [ ] 粗体、斜体、下划线按钮
  - [ ] 列表按钮
  - [ ] 链接按钮
  - [ ] 仅在获得焦点时显示
- [ ] 实现 Markdown 基础语法支持 (可选)
- [ ] 实现文本保存到 SwiftData
- [ ] 集成到 `FloatingContainer`
- [ ] 实现字体大小调整 (可选)

### 5.2 待办组件 (Mini Todo)
- [ ] 创建 `TodoView.swift`
- [ ] 创建 `TodoItemView.swift` - 单个待办项视图
- [ ] 实现待办项列表:
  - [ ] 使用 `List` 或 `VStack` + `ForEach`
  - [ ] 实现复选框
  - [ ] 实现文本显示和编辑
  - [ ] 实现完成状态样式 (删除线、透明度)
- [ ] 实现添加新任务功能:
  - [ ] 添加按钮
  - [ ] 输入框 (内联或弹出)
  - [ ] 回车确认添加
- [ ] 实现删除任务功能 (右键菜单或滑动删除)
- [ ] 实现动画效果:
  - [ ] 添加动画 (滑入、淡入)
  - [ ] 完成动画 (打钩、淡出)
  - [ ] 删除动画 (滑出、淡出)
- [ ] 实现标题编辑 (可选)
- [ ] 实现数据持久化
- [ ] 集成到 `FloatingContainer`

### 5.3 专注倒计时组件 (Focus Timer)
- [ ] 创建 `TimerView.swift`
- [ ] 实现圆形进度条:
  - [ ] 使用 `Circle` + `trim` 实现进度显示
  - [ ] 实现平滑动画 (60fps)
  - [ ] 实现颜色变化 (进行中/完成/暂停)
- [ ] 实现时间显示:
  - [ ] 使用等宽字体
  - [ ] 格式化显示 (MM:SS)
  - [ ] 居中显示
- [ ] 实现计时器逻辑:
  - [ ] 使用 `Timer` 或 `AsyncTimer`
  - [ ] 实现倒计时功能
  - [ ] 实现暂停/继续功能
  - [ ] 实现重置功能
  - [ ] 实现完成通知 (可选)
- [ ] 实现控制按钮:
  - [ ] 开始按钮
  - [ ] 暂停按钮
  - [ ] 重置按钮
  - [ ] 按钮状态切换
- [ ] 实现预设时长选择:
  - [ ] 点击时间显示切换时长
  - [ ] 或添加时长选择器
- [ ] 实现状态文本显示
- [ ] 实现数据持久化 (保存当前状态)
- [ ] 集成到 `FloatingContainer`

### 5.4 相框组件 (Photo Frame)
- [ ] 创建 `PhotoFrameView.swift`
- [ ] 实现图片显示:
  - [ ] 使用 `AsyncImage` 或 `Image`
  - [ ] 实现 `.aspectFit` 填充模式
  - [ ] 实现圆角显示
  - [ ] 实现加载状态
- [ ] 实现占位符视图:
  - [ ] 图标显示
  - [ ] 提示文本
  - [ ] 虚线边框
- [ ] 实现拖拽上传功能:
  - [ ] 监听拖拽事件 (`onDrop`)
  - [ ] 验证文件格式
  - [ ] 验证文件大小
  - [ ] 处理图片加载
  - [ ] 实现拖拽悬停反馈
- [ ] 实现右键菜单:
  - [ ] 更换图片
  - [ ] 删除图片
  - [ ] 切换显示模式
- [ ] 实现图片保存:
  - [ ] 保存到应用沙盒或用户选择的位置
  - [ ] 保存路径到 SwiftData
- [ ] 实现显示模式切换 (适应/填充)
- [ ] 集成到 `FloatingContainer`

## 阶段六：数据持久化与状态管理 (Phase 6: Data & State)

### 6.1 SwiftData 集成
- [ ] 在 App 入口配置 `ModelContainer`
- [ ] 创建 `DataManager.swift` 服务类
- [ ] 实现数据查询: `fetchAllWidgets() -> [Widget]`
- [ ] 实现数据保存: `saveWidget(_:)`
- [ ] 实现数据删除: `deleteWidget(_:)`
- [ ] 实现数据更新: `updateWidget(_:)`

### 6.2 视图模型 (ViewModels)
- [ ] 为每个组件创建对应的 ViewModel:
  - [ ] `StickyNoteViewModel`
  - [ ] `TodoViewModel`
  - [ ] `TimerViewModel`
  - [ ] `PhotoFrameViewModel`
- [ ] 实现数据绑定 (`@Published` 属性)
- [ ] 实现业务逻辑方法
- [ ] 实现自动保存 (防抖处理)

### 6.3 应用状态管理
- [ ] 创建 `AppState.swift` 全局状态类
- [ ] 管理所有窗口的状态
- [ ] 管理菜单栏状态
- [ ] 实现状态同步

## 阶段七：交互细节打磨 (Phase 7: Polish)

### 7.1 悬停交互优化
- [ ] 优化悬停检测范围 (20pt 缓冲区)
- [ ] 优化悬停延迟 (避免误触发)
- [ ] 优化操作栏显示/隐藏动画
- [ ] 优化容器状态切换动画

### 7.2 拖拽交互优化
- [ ] 优化拖拽手感 (阻尼、惯性)
- [ ] 实现拖拽边界限制
- [ ] 实现拖拽对齐辅助 (可选)
- [ ] 优化拖拽视觉反馈

### 7.3 动画优化
- [ ] 统一所有动画时长和缓动函数
- [ ] 优化列表项动画 (添加/删除/完成)
- [ ] 优化按钮点击反馈
- [ ] 优化页面转场动画
- [ ] 实现弹性动画 (spring) 用于特殊场景

### 7.4 性能优化
- [ ] 优化窗口渲染性能
- [ ] 实现视图懒加载
- [ ] 优化图片加载和缓存
- [ ] 优化 SwiftData 查询性能
- [ ] 实现防抖和节流 (debounce/throttle)

### 7.5 错误处理
- [ ] 实现文件读取错误处理
- [ ] 实现网络错误处理 (如果有)
- [ ] 实现数据保存错误处理
- [ ] 实现用户友好的错误提示

### 7.6 可访问性
- [ ] 添加 VoiceOver 支持
- [ ] 添加键盘导航支持
- [ ] 确保文本对比度符合 WCAG AA 标准
- [ ] 添加可访问性标签和提示

## 阶段八：测试与优化 (Phase 8: Testing & Optimization)

### 8.1 功能测试
- [ ] 测试所有组件的创建、编辑、删除功能
- [ ] 测试窗口拖拽和位置保存
- [ ] 测试数据持久化 (重启应用)
- [ ] 测试多显示器场景
- [ ] 测试深色/浅色模式切换
- [ ] 测试不同屏幕分辨率

### 8.2 性能测试
- [ ] 测试多窗口性能 (10+ 个组件)
- [ ] 测试内存使用情况
- [ ] 测试 CPU 使用情况
- [ ] 测试启动时间
- [ ] 测试响应速度

### 8.3 用户体验测试
- [ ] 收集用户反馈
- [ ] 优化交互流程
- [ ] 修复发现的 bug
- [ ] 优化视觉细节

### 8.4 代码质量
- [ ] 代码审查
- [ ] 添加代码注释
- [ ] 重构重复代码
- [ ] 优化代码结构

## 阶段九：打包与发布准备 (Phase 9: Distribution)

### 9.1 应用签名与公证
- [ ] 配置开发者证书
- [ ] 配置应用签名
- [ ] 进行应用公证 (Notarization)
- [ ] 测试签名后的应用

### 9.2 应用图标与资源
- [ ] 设计并添加应用图标 (所有尺寸)
- [ ] 添加菜单栏图标
- [ ] 优化资源文件大小
- [ ] 添加应用内资源 (如果有)

### 9.3 文档编写
- [ ] 编写用户使用手册
- [ ] 编写开发者文档 (API 文档)
- [ ] 更新 README.md
- [ ] 编写更新日志 (CHANGELOG.md)

### 9.4 发布准备
- [ ] 准备应用商店截图
- [ ] 编写应用描述
- [ ] 准备营销材料
- [ ] 配置自动更新机制 (Sparkle 或其他)

---

## 开发优先级建议

**MVP (Minimum Viable Product) 版本应包含:**
1. ✅ 项目初始化 (阶段一)
2. ✅ 基础设计系统 (阶段二，简化版)
3. ✅ 窗口引擎核心功能 (阶段三，基础版)
4. ✅ 通用容器组件 (阶段四，基础版)
5. ✅ 4个核心组件基础功能 (阶段五)
6. ✅ 数据持久化 (阶段六，基础版)

**后续迭代版本:**
- 交互细节打磨 (阶段七)
- 性能优化 (阶段八)
- 高级功能 (拖拽排序、主题自定义等)

---

## 注意事项

1. **开发顺序:** 建议按照阶段顺序开发，每个阶段完成后进行测试
2. **代码质量:** 保持代码整洁，及时重构
3. **用户体验:** 始终以用户体验为中心，及时收集反馈
4. **性能:** 注意性能优化，避免内存泄漏
5. **兼容性:** 确保在不同 macOS 版本上正常工作
6. **可维护性:** 编写清晰的代码和注释，便于后续维护

