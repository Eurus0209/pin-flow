//
//  FloatingContainer.swift
//  PinFlow
//
//  悬浮容器组件
//

import SwiftUI

struct FloatingContainer<Content: View>: View {
    let widget: BaseWidget
    let content: Content
    @State private var isHovered = false
    @State private var isDragging = false
    @State private var dragOffset = CGSize.zero
    
    @Environment(\.modelContext) private var modelContext
    
    init(widget: BaseWidget, @ViewBuilder content: () -> Content) {
        self.widget = widget
        self.content = content()
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // 操作栏（悬停时显示）
            if isHovered {
                ControlBar(widget: widget)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
            
            // 内容区域
            content
        }
        .frame(width: widget.width, height: widget.height)
        .glassContainer()
        .overlay(
            RoundedRectangle(cornerRadius: CornerRadius.large)
                .stroke(isHovered ? Color.pinFlowAccent.opacity(0.5) : Color.clear, lineWidth: 1)
        )
        .scaleEffect(isDragging ? 1.02 : 1.0)
        .opacity(isDragging ? 0.95 : 1.0)
        .onHover { hovering in
            withAnimation(.pinFlowStandard) {
                isHovered = hovering
            }
        }
        .gesture(
            DragGesture()
                .onChanged { value in
                    if !isDragging {
                        isDragging = true
                    }
                    dragOffset = value.translation
                }
                .onEnded { value in
                    isDragging = false
                    // 更新位置
                    let newX = widget.positionX + value.translation.width
                    let newY = widget.positionY - value.translation.height
                    widget.positionX = newX
                    widget.positionY = newY
                    widget.touch()
                    
                    // 更新窗口位置
                    WindowManager.shared.setPosition(
                        NSPoint(x: newX, y: NSScreen.main!.frame.height - newY - widget.height),
                        for: widget.id
                    )
                    
                    dragOffset = .zero
                }
        )
        .offset(dragOffset)
    }
}

