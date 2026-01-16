//
//  Color+PinFlow.swift
//  PinFlow
//
//  PinFlow 颜色系统扩展
//

import SwiftUI

extension Color {
    // MARK: - 背景色
    
    /// PinFlow 背景色（动态适配深色/浅色模式）
    static var pinFlowBackground: Color {
        Color(light: Color.white.opacity(0.4), dark: Color.black.opacity(0.3))
    }
    
    // MARK: - 文本色
    
    /// 主文本色
    static var pinFlowTextPrimary: Color {
        Color(light: Color.black.opacity(0.9), dark: Color.white.opacity(0.95))
    }
    
    /// 次文本色
    static var pinFlowTextSecondary: Color {
        Color(light: Color.black.opacity(0.7), dark: Color.white.opacity(0.7))
    }
    
    /// 辅助文本色
    static var pinFlowTextTertiary: Color {
        Color(light: Color.black.opacity(0.5), dark: Color.white.opacity(0.5))
    }
    
    // MARK: - 强调色
    
    /// PinFlow 强调色（使用系统强调色）
    static var pinFlowAccent: Color {
        Color.accentColor
    }
    
    /// 成功色
    static var pinFlowSuccess: Color {
        Color(red: 52/255, green: 199/255, blue: 89/255)
    }
    
    /// 警告色
    static var pinFlowWarning: Color {
        Color(red: 255/255, green: 159/255, blue: 10/255)
    }
    
    /// 错误色
    static var pinFlowError: Color {
        Color(red: 255/255, green: 59/255, blue: 48/255)
    }
    
    // MARK: - 交互色
    
    /// 悬停背景色
    static var pinFlowHoverBackground: Color {
        Color(light: Color.black.opacity(0.05), dark: Color.white.opacity(0.1))
    }
    
    /// 按下背景色
    static var pinFlowPressBackground: Color {
        Color(light: Color.black.opacity(0.1), dark: Color.white.opacity(0.15))
    }
    
    /// 选中背景色
    static var pinFlowSelectedBackground: Color {
        Color.accentColor.opacity(0.2)
    }
    
    /// 边框色
    static var pinFlowBorder: Color {
        Color(light: Color.white.opacity(0.3), dark: Color.white.opacity(0.3))
    }
    
    // MARK: - 辅助方法
    
    /// 创建动态颜色（根据深色/浅色模式）
    init(light: Color, dark: Color) {
        #if os(macOS)
        self.init(nsColor: NSColor(name: nil) { appearance in
            switch appearance.name {
            case .darkAqua, .vibrantDark, .accessibilityHighContrastDarkAqua, .accessibilityHighContrastVibrantDark:
                return NSColor(dark)
            default:
                return NSColor(light)
            }
        })
        #else
        self.init(uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? UIColor(dark) : UIColor(light)
        })
        #endif
    }
}

