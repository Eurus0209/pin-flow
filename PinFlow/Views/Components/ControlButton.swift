//
//  ControlButton.swift
//  PinFlow
//
//  操作按钮组件
//

import SwiftUI

struct ControlButton: View {
    let icon: String
    let action: () -> Void
    @State private var isHovered = false
    @State private var isPressed = false
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 12))
                .foregroundColor(.pinFlowTextSecondary)
                .frame(width: 16, height: 16)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .background(
            RoundedRectangle(cornerRadius: 4)
                .fill(isPressed ? Color.pinFlowPressBackground : 
                      isHovered ? Color.pinFlowHoverBackground : Color.clear)
        )
        .scaleEffect(isPressed ? 0.95 : 1.0)
        .onHover { hovering in
            withAnimation(.pinFlowQuick) {
                isHovered = hovering
            }
        }
        .onLongPressGesture(minimumDuration: 0, maximumDistance: .infinity, pressing: { pressing in
            withAnimation(.pinFlowQuick) {
                isPressed = pressing
            }
        }, perform: {})
    }
}

