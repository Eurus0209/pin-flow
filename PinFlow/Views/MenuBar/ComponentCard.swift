//
//  ComponentCard.swift
//  PinFlow
//
//  组件选择卡片
//

import SwiftUI

struct ComponentCard: View {
    let type: WidgetType
    let action: () -> Void
    @State private var isHovered = false
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: Spacing.m) {
                Image(systemName: type.iconName)
                    .font(.system(size: 32))
                    .foregroundColor(.pinFlowAccent)
                
                Text(type.displayName)
                    .font(.pinFlowBody)
                    .foregroundColor(.pinFlowTextPrimary)
            }
            .frame(width: 140, height: 100)
            .glassCard()
            .scaleEffect(isHovered ? 1.05 : 1.0)
        }
        .buttonStyle(.plain)
        .onHover { hovering in
            withAnimation(.pinFlowStandard) {
                isHovered = hovering
            }
        }
    }
}

