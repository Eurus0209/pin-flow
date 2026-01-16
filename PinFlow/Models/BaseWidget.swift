//
//  BaseWidget.swift
//  PinFlow
//
//  基础组件模型
//

import Foundation
import SwiftData

/// 基础组件协议
@Model
final class BaseWidget: Identifiable {
    var id: UUID
    var type: String  // WidgetType 的 rawValue
    var positionX: Double
    var positionY: Double
    var width: Double
    var height: Double
    var createdAt: Date
    var updatedAt: Date
    
    init(
        id: UUID = UUID(),
        type: WidgetType,
        positionX: Double = 100,
        positionY: Double = 100,
        width: Double = 300,
        height: Double = 200,
        createdAt: Date = Date(),
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.type = type.rawValue
        self.positionX = positionX
        self.positionY = positionY
        self.width = width
        self.height = height
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
    
    /// 获取组件类型
    var widgetType: WidgetType? {
        WidgetType(rawValue: type)
    }
    
    /// 更新修改时间
    func touch() {
        self.updatedAt = Date()
    }
}

