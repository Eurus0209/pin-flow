//
//  WidgetFactory.swift
//  PinFlow
//
//  组件工厂
//

import Foundation
import SwiftData

/// 组件工厂
class WidgetFactory {
    /// 创建组件
    static func createWidget(
        type: WidgetType,
        position: NSPoint = NSPoint(x: 100, y: 100),
        size: NSSize = NSSize(width: 300, height: 200),
        context: ModelContext
    ) -> BaseWidget {
        let baseWidget = BaseWidget(
            type: type,
            positionX: position.x,
            positionY: position.y,
            width: size.width,
            height: size.height
        )
        
        // 根据类型创建对应的具体组件
        switch type {
        case .stickyNote:
            let stickyNote = StickyNoteWidget()
            stickyNote.baseWidget = baseWidget
            context.insert(stickyNote)
            
        case .todo:
            let todo = TodoWidget()
            todo.baseWidget = baseWidget
            context.insert(todo)
            
        case .timer:
            let timer = TimerWidget()
            timer.baseWidget = baseWidget
            context.insert(timer)
            
        case .photoFrame:
            let photoFrame = PhotoFrameWidget()
            photoFrame.baseWidget = baseWidget
            context.insert(photoFrame)
        }
        
        context.insert(baseWidget)
        
        return baseWidget
    }
}

