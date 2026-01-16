//
//  TodoWidget.swift
//  PinFlow
//
//  待办组件模型
//

import Foundation
import SwiftData

@Model
final class TodoWidget: Identifiable {
    var id: UUID
    var title: String?
    @Relationship(deleteRule: .cascade) var items: [TodoItem]
    var baseWidget: BaseWidget?
    
    init(
        id: UUID = UUID(),
        title: String? = nil,
        items: [TodoItem] = []
    ) {
        self.id = id
        self.title = title
        self.items = items
    }
}

