//
//  ControlBar.swift
//  PinFlow
//
//  操作栏组件
//

import SwiftUI

struct ControlBar: View {
    let widget: BaseWidget
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        HStack {
            // 移动手柄
            Image(systemName: "line.3.horizontal")
                .font(.system(size: 12))
                .foregroundColor(.pinFlowTextSecondary)
                .frame(width: 16, height: 16)
            
            Spacer()
            
            // 设置按钮（暂未实现）
            // ControlButton(icon: "gearshape", action: {})
            
            // 关闭按钮
            ControlButton(icon: "xmark", action: {
                closeWidget()
            })
        }
        .padding(.horizontal, Spacing.s)
        .padding(.vertical, Spacing.xs)
        .frame(height: 32)
        .background(Color.pinFlowHoverBackground.opacity(0.5))
    }
    
    private func closeWidget() {
        // 关闭窗口
        WindowManager.shared.closeWindow(widget.id)
        
        // 从数据库删除
        modelContext.delete(widget)
        
        do {
            try modelContext.save()
        } catch {
            print("删除组件失败: \(error)")
        }
    }
}

