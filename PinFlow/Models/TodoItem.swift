//
//  TodoItem.swift
//  PinFlow
//
//  待办项模型
//

import Foundation
import SwiftData

@Model
final class TodoItem: Identifiable {
    var id: UUID
    var text: String
    var isCompleted: Bool
    var createdAt: Date
    var order: Int  // 排序顺序
    
    init(
        id: UUID = UUID(),
        text: String,
        isCompleted: Bool = false,
        createdAt: Date = Date(),
        order: Int = 0
    ) {
        self.id = id
        self.text = text
        self.isCompleted = isCompleted
        self.createdAt = createdAt
        self.order = order
    }
}

