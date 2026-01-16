//
//  PinFlowApp.swift
//  PinFlow
//
//  应用入口
//

import SwiftUI
import SwiftData

@main
struct PinFlowApp: App {
    @StateObject private var menuBarManager = MenuBarManager.shared
    @State private var modelContainer: ModelContainer?
    
    var body: some Scene {
        Settings {
            EmptyView()
        }
    }
    
    init() {
        // 配置 SwiftData
        let schema = Schema([
            BaseWidget.self,
            StickyNoteWidget.self,
            TodoWidget.self,
            TodoItem.self,
            TimerWidget.self,
            PhotoFrameWidget.self
        ])
        
        let modelConfiguration = ModelConfiguration(schema: schema)
        
        do {
            let container = try ModelContainer(
                for: schema,
                configurations: [modelConfiguration]
            )
            
            // 设置窗口管理器的 ModelContext
            WindowManager.shared.setModelContext(container.mainContext)
            
            // 初始化菜单栏
            menuBarManager.setup(modelContext: container.mainContext)
            
            // 加载已存在的组件并创建窗口
            loadExistingWidgets(context: container.mainContext)
            
            self.modelContainer = container
            
        } catch {
            fatalError("无法初始化 ModelContainer: \(error)")
        }
    }
    
    private func loadExistingWidgets(context: ModelContext) {
        let descriptor = FetchDescriptor<BaseWidget>()
        
        do {
            let widgets = try context.fetch(descriptor)
            for widget in widgets {
                let window = WindowManager.shared.createWindow(for: widget)
                window.makeKeyAndOrderFront(nil)
            }
        } catch {
            print("加载已存在组件失败: \(error)")
        }
    }
}

