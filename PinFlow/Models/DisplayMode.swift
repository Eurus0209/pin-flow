//
//  DisplayMode.swift
//  PinFlow
//
//  图片显示模式枚举
//

import Foundation

/// 图片显示模式
enum DisplayMode: String, Codable {
    case aspectFit = "aspect_fit"      // 适应窗口
    case aspectFill = "aspect_fill"    // 填充窗口
}

