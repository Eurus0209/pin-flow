//
//  StickyNoteView.swift
//  PinFlow
//
//  便签组件视图
//

import SwiftUI
import SwiftData

struct StickyNoteView: View {
    let widget: BaseWidget
    @State private var content: String = ""
    @State private var isFocused = false
    
    @Environment(\.modelContext) private var modelContext
    @Query private var stickyNotes: [StickyNoteWidget]
    
    private var stickyNote: StickyNoteWidget? {
        stickyNotes.first { $0.baseWidget?.id == widget.id }
    }
    
    var body: some View {
        FloatingContainer(widget: widget) {
            VStack(spacing: 0) {
                // 文本编辑区域
                TextEditor(text: $content)
                    .font(.pinFlowBody)
                    .foregroundColor(.pinFlowTextPrimary)
                    .padding(Spacing.m)
                    .background(Color.clear)
                    .scrollContentBackground(.hidden)
                    .onAppear {
                        if let note = stickyNote {
                            content = note.content
                        }
                    }
                    .onChange(of: content) { oldValue, newValue in
                        saveContent(newValue)
                    }
                    .onFocusChange { focused in
                        withAnimation(.pinFlowQuick) {
                            isFocused = focused
                        }
                    }
                
                // 格式化工具栏（获得焦点时显示）
                if isFocused {
                    HStack(spacing: Spacing.xs) {
                        // TODO: 实现格式化按钮
                        Spacer()
                    }
                    .padding(.horizontal, Spacing.m)
                    .padding(.vertical, Spacing.xs)
                    .frame(height: 32)
                    .background(Color.pinFlowHoverBackground.opacity(0.3))
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
                }
            }
        }
    }
    
    private func saveContent(_ newContent: String) {
        if let note = stickyNote {
            note.content = newContent
            note.baseWidget?.touch()
        } else {
            // 创建新的便签
            let newNote = StickyNoteWidget(content: newContent)
            newNote.baseWidget = widget
            modelContext.insert(newNote)
        }
        
        do {
            try modelContext.save()
        } catch {
            print("保存便签失败: \(error)")
        }
    }
}

// TextEditor 焦点检测扩展（简化实现）
extension View {
    func onFocusChange(_ handler: @escaping (Bool) -> Void) -> some View {
        self.onTapGesture {
            handler(true)
        }
    }
}

