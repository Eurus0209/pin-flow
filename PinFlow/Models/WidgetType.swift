//
//  WidgetType.swift
//  PinFlow
//
//  组件类型枚举
//

import Foundation

/// 组件类型
enum WidgetType: String, Codable, CaseIterable {
    case stickyNote = "sticky_note"
    case todo = "todo"
    case timer = "timer"
    case photoFrame = "photo_frame"
    
    /// 显示名称
    var displayName: String {
        switch self {
        case .stickyNote:
            return "便签"
        case .todo:
            return "待办"
        case .timer:
            return "计时器"
        case .photoFrame:
            return "相框"
        }
    }
    
    /// SF Symbols 图标名称
    var iconName: String {
        switch self {
        case .stickyNote:
            return "note.text"
        case .todo:
            return "checklist"
        case .timer:
            return "timer"
        case .photoFrame:
            return "photo"
        }
    }
}

