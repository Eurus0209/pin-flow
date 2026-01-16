//
//  WidgetListItem.swift
//  PinFlow
//
//  组件列表项
//

import SwiftUI
import SwiftData

struct WidgetListItem: View {
    let widget: BaseWidget
    @Environment(\.modelContext) private var modelContext
    @State private var isHovered = false
    
    var body: some View {
        HStack {
            Image(systemName: widget.widgetType?.iconName ?? "square")
                .font(.system(size: 16))
                .foregroundColor(.pinFlowAccent)
                .frame(width: 20, height: 20)
            
            Text(widget.widgetType?.displayName ?? "未知")
                .font(.pinFlowBody)
                .foregroundColor(.pinFlowTextPrimary)
            
            Spacer()
            
            if isHovered {
                Button(action: deleteWidget) {
                    Image(systemName: "xmark")
                        .font(.system(size: 12))
                        .foregroundColor(.pinFlowTextSecondary)
                        .frame(width: 16, height: 16)
                }
                .buttonStyle(.plain)
                .transition(.opacity)
            }
        }
        .padding(.horizontal, Spacing.m)
        .padding(.vertical, Spacing.s)
        .frame(height: 44)
        .background(isHovered ? Color.pinFlowHoverBackground : Color.clear)
        .onHover { hovering in
            withAnimation(.pinFlowQuick) {
                isHovered = hovering
            }
        }
    }
    
    private func deleteWidget() {
        WindowManager.shared.closeWindow(widget.id)
        modelContext.delete(widget)
        
        do {
            try modelContext.save()
        } catch {
            print("删除组件失败: \(error)")
        }
    }
}

