//
//  Animation+PinFlow.swift
//  PinFlow
//
//  PinFlow 动画系统扩展
//

import SwiftUI

extension Animation {
    /// 快速动画 (0.15s, easeInOut)
    static var pinFlowQuick: Animation {
        .easeInOut(duration: 0.15)
    }
    
    /// 标准动画 (0.25s, easeInOut)
    static var pinFlowStandard: Animation {
        .easeInOut(duration: 0.25)
    }
    
    /// 慢速动画 (0.4s, easeInOut)
    static var pinFlowSlow: Animation {
        .easeInOut(duration: 0.4)
    }
    
    /// 弹性动画
    static var pinFlowSpring: Animation {
        .spring(response: 0.3, dampingFraction: 0.7)
    }
}

