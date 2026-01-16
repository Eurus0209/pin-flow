//
//  TimerWidget.swift
//  PinFlow
//
//  计时器组件模型
//

import Foundation
import SwiftData

@Model
final class TimerWidget: Identifiable {
    var id: UUID
    var duration: TimeInterval  // 预设时长（秒）
    var currentTime: TimeInterval  // 当前剩余时间（秒）
    var isRunning: Bool
    var timerType: String  // TimerType 的 rawValue
    var baseWidget: BaseWidget?
    
    init(
        id: UUID = UUID(),
        duration: TimeInterval = 1500,  // 默认 25 分钟
        currentTime: TimeInterval = 1500,
        isRunning: Bool = false,
        timerType: TimerType = .focus
    ) {
        self.id = id
        self.duration = duration
        self.currentTime = currentTime
        self.isRunning = isRunning
        self.timerType = timerType.rawValue
    }
    
    /// 获取计时器类型
    var type: TimerType {
        get {
            TimerType(rawValue: timerType) ?? .focus
        }
        set {
            timerType = newValue.rawValue
        }
    }
}

