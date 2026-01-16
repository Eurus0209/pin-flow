//
//  StickyNoteWidget.swift
//  PinFlow
//
//  便签组件模型
//

import Foundation
import SwiftData

@Model
final class StickyNoteWidget: Identifiable {
    var id: UUID
    var content: String
    var fontSize: Double
    var textColor: String?
    var baseWidget: BaseWidget?
    
    init(
        id: UUID = UUID(),
        content: String = "",
        fontSize: Double = 13.0,
        textColor: String? = nil
    ) {
        self.id = id
        self.content = content
        self.fontSize = fontSize
        self.textColor = textColor
    }
}

