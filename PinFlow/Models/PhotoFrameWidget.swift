//
//  PhotoFrameWidget.swift
//  PinFlow
//
//  相框组件模型
//

import Foundation
import SwiftData

@Model
final class PhotoFrameWidget: Identifiable {
    var id: UUID
    var imagePath: String?
    var displayMode: String  // DisplayMode 的 rawValue
    var baseWidget: BaseWidget?
    
    init(
        id: UUID = UUID(),
        imagePath: String? = nil,
        displayMode: DisplayMode = .aspectFit
    ) {
        self.id = id
        self.imagePath = imagePath
        self.displayMode = displayMode.rawValue
    }
    
    /// 获取显示模式
    var mode: DisplayMode {
        get {
            DisplayMode(rawValue: displayMode) ?? .aspectFit
        }
        set {
            displayMode = newValue.rawValue
        }
    }
}

