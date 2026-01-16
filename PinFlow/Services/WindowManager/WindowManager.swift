//
//  WindowManager.swift
//  PinFlow
//
//  窗口管理器
//

import AppKit
import SwiftUI
import SwiftData

/// 窗口管理器（单例）
class WindowManager: ObservableObject {
    static let shared = WindowManager()
    
    private var windows: [UUID: NSWindow] = [:]
    private var modelContext: ModelContext?
    
    private init() {}
    
    /// 设置 ModelContext
    func setModelContext(_ context: ModelContext) {
        self.modelContext = context
    }
    
    /// 创建窗口
    func createWindow(for widget: BaseWidget) -> NSWindow {
        let window = NSWindow(
            contentRect: NSRect(
                x: widget.positionX,
                y: NSScreen.main!.frame.height - widget.positionY - widget.height,
                width: widget.width,
                height: widget.height
            ),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        
        // 配置窗口属性
        window.level = .floating
        window.collectionBehavior = [.canJoinAllSpaces, .stationary]
        window.backgroundColor = .clear
        window.isOpaque = false
        window.hasShadow = true
        window.isMovableByWindowBackground = true
        window.ignoresMouseEvents = false
        
        // 创建对应的视图
        let contentView = createView(for: widget)
        window.contentView = NSHostingView(rootView: contentView)
        
        // 保存窗口引用
        windows[widget.id] = window
        
        return window
    }
    
    /// 创建对应的视图
    private func createView(for widget: BaseWidget) -> some View {
        guard let widgetType = widget.widgetType,
              let modelContext = modelContext else {
            return AnyView(Text("未知组件类型"))
        }
        
        let view: AnyView
        switch widgetType {
        case .stickyNote:
            view = AnyView(StickyNoteView(widget: widget)
                .environment(\.modelContext, modelContext))
        case .todo:
            view = AnyView(TodoView(widget: widget)
                .environment(\.modelContext, modelContext))
        case .timer:
            view = AnyView(TimerView(widget: widget)
                .environment(\.modelContext, modelContext))
        case .photoFrame:
            view = AnyView(PhotoFrameView(widget: widget)
                .environment(\.modelContext, modelContext))
        }
        
        return view
    }
    
    /// 显示窗口
    func showWindow(_ widgetId: UUID) {
        guard let window = windows[widgetId] else { return }
        window.makeKeyAndOrderFront(nil)
    }
    
    /// 隐藏窗口
    func hideWindow(_ widgetId: UUID) {
        guard let window = windows[widgetId] else { return }
        window.orderOut(nil)
    }
    
    /// 关闭窗口
    func closeWindow(_ widgetId: UUID) {
        guard let window = windows[widgetId] else { return }
        window.close()
        windows.removeValue(forKey: widgetId)
    }
    
    /// 更新窗口
    func updateWindow(_ widget: BaseWidget) {
        guard let window = windows[widget.id] else { return }
        
        // 更新窗口位置和大小
        let frame = NSRect(
            x: widget.positionX,
            y: NSScreen.main!.frame.height - widget.positionY - widget.height,
            width: widget.width,
            height: widget.height
        )
        window.setFrame(frame, display: true)
        
        // 更新内容视图
        let contentView = createView(for: widget)
        window.contentView = NSHostingView(rootView: contentView)
    }
    
    /// 设置窗口位置
    func setPosition(_ point: NSPoint, for widgetId: UUID) {
        guard let window = windows[widgetId] else { return }
        var frame = window.frame
        frame.origin = point
        window.setFrame(frame, display: true)
    }
    
    /// 设置窗口大小
    func setSize(_ size: NSSize, for widgetId: UUID) {
        guard let window = windows[widgetId] else { return }
        var frame = window.frame
        frame.size = size
        window.setFrame(frame, display: true)
    }
    
    /// 获取所有窗口 ID
    func getAllWindowIds() -> [UUID] {
        Array(windows.keys)
    }
}

