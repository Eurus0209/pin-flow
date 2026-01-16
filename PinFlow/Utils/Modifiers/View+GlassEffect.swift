//
//  View+GlassEffect.swift
//  PinFlow
//
//  毛玻璃效果 Modifier
//

import SwiftUI

extension View {
    /// 毛玻璃效果
    /// - Parameters:
    ///   - material: 材质类型
    ///   - opacity: 不透明度 (0.0 - 1.0)
    ///   - blurRadius: 模糊半径
    func glassEffect(
        material: Material = .ultraThinMaterial,
        opacity: Double = 0.85,
        blurRadius: CGFloat = 20
    ) -> some View {
        self
            .background(material.opacity(opacity))
            .background(.ultraThinMaterial.opacity(opacity))
    }
    
    /// 标准卡片样式
    func glassCard() -> some View {
        self
            .glassEffect(material: .ultraThinMaterial, opacity: 0.85, blurRadius: 20)
            .cornerRadius(CornerRadius.medium)
            .overlay(
                RoundedRectangle(cornerRadius: CornerRadius.medium)
                    .stroke(Color.pinFlowBorder.opacity(0.3), lineWidth: 0.5)
            )
            .shadow(color: .black.opacity(0.1), radius: 12, x: 0, y: 4)
    }
    
    /// 主容器样式
    func glassContainer() -> some View {
        self
            .glassEffect(material: .ultraThinMaterial, opacity: 0.85, blurRadius: 20)
            .cornerRadius(CornerRadius.large)
            .overlay(
                RoundedRectangle(cornerRadius: CornerRadius.large)
                    .stroke(Color.pinFlowBorder.opacity(0.3), lineWidth: 0.5)
            )
            .shadow(color: .black.opacity(0.1), radius: 12, x: 0, y: 4)
    }
    
    /// 悬停状态容器样式
    func glassContainerHover() -> some View {
        self
            .glassEffect(material: .regularMaterial, opacity: 0.9, blurRadius: 25)
            .cornerRadius(CornerRadius.large)
            .overlay(
                RoundedRectangle(cornerRadius: CornerRadius.large)
                    .stroke(Color.pinFlowBorder.opacity(0.4), lineWidth: 1)
            )
            .shadow(color: .black.opacity(0.15), radius: 16, x: 0, y: 6)
    }
}

