//
//  Font+PinFlow.swift
//  PinFlow
//
//  PinFlow 字体系统扩展
//

import SwiftUI

extension Font {
    /// H1 - 大标题 (28pt, bold)
    static var pinFlowH1: Font {
        .system(size: 28, weight: .bold, design: .default)
    }
    
    /// H2 - 中标题 (22pt, semibold)
    static var pinFlowH2: Font {
        .system(size: 22, weight: .semibold, design: .default)
    }
    
    /// H3 - 小标题 (17pt, semibold)
    static var pinFlowH3: Font {
        .system(size: 17, weight: .semibold, design: .default)
    }
    
    /// Body - 正文 (13pt, regular)
    static var pinFlowBody: Font {
        .system(size: 13, weight: .regular, design: .default)
    }
    
    /// Body Small - 小正文 (11pt, regular)
    static var pinFlowBodySmall: Font {
        .system(size: 11, weight: .regular, design: .default)
    }
    
    /// Caption - 说明 (10pt, regular)
    static var pinFlowCaption: Font {
        .system(size: 10, weight: .regular, design: .default)
    }
    
    /// Timer - 计时器数字 (28pt, monospaced, medium)
    static var pinFlowTimer: Font {
        .system(size: 28, weight: .medium, design: .monospaced)
    }
}

