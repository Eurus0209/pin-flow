//
//  ComponentCenterView.swift
//  PinFlow
//
//  组件中心视图
//

import SwiftUI
import SwiftData

struct ComponentCenterView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var widgets: [BaseWidget]
    
    var body: some View {
        VStack(spacing: 0) {
            // 标题栏
            HStack {
                Text("PinFlow")
                    .font(.pinFlowH2)
                    .foregroundColor(.pinFlowTextPrimary)
                Spacer()
            }
            .padding(.horizontal, Spacing.l)
            .padding(.vertical, Spacing.m)
            .frame(height: 44)
            
            Divider()
            
            // 组件选择网格
            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: Spacing.l),
                GridItem(.flexible(), spacing: Spacing.l)
            ], spacing: Spacing.l) {
                ForEach(WidgetType.allCases, id: \.self) { type in
                    ComponentCard(type: type) {
                        createWidget(type: type)
                    }
                }
            }
            .padding(Spacing.l)
            
            Divider()
            
            // 已创建的组件列表
            if !widgets.isEmpty {
                VStack(alignment: .leading, spacing: 0) {
                    Text("已创建的组件 (\(widgets.count))")
                        .font(.pinFlowBodySmall)
                        .foregroundColor(.pinFlowTextSecondary)
                        .padding(.horizontal, Spacing.l)
                        .padding(.vertical, Spacing.s)
                    
                    List {
                        ForEach(widgets) { widget in
                            WidgetListItem(widget: widget)
                        }
                    }
                    .listStyle(.plain)
                    .frame(height: min(CGFloat(widgets.count) * 44, 200))
                }
            }
            
            Spacer()
            
            Divider()
            
            // 底部操作栏
            HStack {
                Button("设置") {
                    // TODO: 打开设置
                }
                .buttonStyle(.plain)
                .foregroundColor(.pinFlowTextSecondary)
                
                Spacer()
                
                Button("关于") {
                    // TODO: 显示关于
                }
                .buttonStyle(.plain)
                .foregroundColor(.pinFlowTextSecondary)
                
                Spacer()
                
                Button("退出") {
                    NSApplication.shared.terminate(nil)
                }
                .buttonStyle(.plain)
                .foregroundColor(.pinFlowTextSecondary)
            }
            .padding(.horizontal, Spacing.l)
            .padding(.vertical, Spacing.m)
        }
        .frame(width: 320, height: 500)
    }
    
    private func createWidget(type: WidgetType) {
        let screenFrame = NSScreen.main!.frame
        let centerX = screenFrame.width / 2 - 150
        let centerY = screenFrame.height / 2 - 100
        
        let widget = WidgetFactory.createWidget(
            type: type,
            position: NSPoint(x: centerX, y: centerY),
            size: NSSize(width: 300, height: 200),
            context: modelContext
        )
        
        do {
            try modelContext.save()
            
            // 创建并显示窗口
            let window = WindowManager.shared.createWindow(for: widget)
            window.makeKeyAndOrderFront(nil)
        } catch {
            print("创建组件失败: \(error)")
        }
    }
}

