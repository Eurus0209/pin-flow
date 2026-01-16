//
//  MenuBarManager.swift
//  PinFlow
//
//  菜单栏管理器
//

import AppKit
import SwiftUI
import SwiftData

class MenuBarManager: ObservableObject {
    static let shared = MenuBarManager()
    
    private var statusItem: NSStatusItem?
    private var popover: NSPopover?
    private var modelContext: ModelContext?
    
    private init() {}
    
    func setup(modelContext: ModelContext) {
        self.modelContext = modelContext
        
        // 创建状态栏项
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        
        if let button = statusItem?.button {
            button.image = NSImage(systemSymbolName: "pin.fill", accessibilityDescription: "PinFlow")
            button.action = #selector(togglePopover)
            button.target = self
        }
        
        // 创建 Popover
        popover = NSPopover()
        popover?.contentSize = NSSize(width: 320, height: 500)
        popover?.behavior = .transient
        
        let contentView = ComponentCenterView()
            .environment(\.modelContext, modelContext)
        popover?.contentViewController = NSHostingController(rootView: contentView)
    }
    
    @objc func togglePopover() {
        guard let popover = popover, let button = statusItem?.button else { return }
        
        if popover.isShown {
            popover.performClose(nil)
        } else {
            popover.show(relativeTo: button.bounds, of: button, preferredEdge: .minY)
        }
    }
}

