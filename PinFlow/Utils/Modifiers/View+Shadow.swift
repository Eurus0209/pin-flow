//
//  View+Shadow.swift
//  PinFlow
//
//  阴影系统 Modifier
//

import SwiftUI

extension View {
    /// PinFlow 阴影样式
    /// - Parameter style: 阴影样式
    func pinFlowShadow(style: ShadowStyle = .default) -> some View {
        switch style {
        case .default:
            return self.shadow(color: .black.opacity(0.1), radius: 12, x: 0, y: 4)
        case .hover:
            return self.shadow(color: .black.opacity(0.15), radius: 16, x: 0, y: 6)
        case .active:
            return self.shadow(color: .black.opacity(0.2), radius: 20, x: 0, y: 8)
        case .none:
            return self.shadow(color: .clear, radius: 0)
        }
    }
}

/// 阴影样式
enum ShadowStyle {
    case `default`
    case hover
    case active
    case none
}

