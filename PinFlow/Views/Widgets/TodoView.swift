//
//  TodoView.swift
//  PinFlow
//
//  待办组件视图
//

import SwiftUI
import SwiftData

struct TodoView: View {
    let widget: BaseWidget
    @State private var newItemText = ""
    @State private var isAddingItem = false
    
    @Environment(\.modelContext) private var modelContext
    @Query private var todos: [TodoWidget]
    
    private var todo: TodoWidget? {
        todos.first { $0.baseWidget?.id == widget.id }
    }
    
    private var sortedItems: [TodoItem] {
        (todo?.items ?? []).sorted { $0.order < $1.order }
    }
    
    var body: some View {
        FloatingContainer(widget: widget) {
            VStack(alignment: .leading, spacing: 0) {
                // 标题（可选）
                if let title = todo?.title, !title.isEmpty {
                    Text(title)
                        .font(.pinFlowH3)
                        .foregroundColor(.pinFlowTextPrimary)
                        .padding(.horizontal, Spacing.m)
                        .padding(.top, Spacing.m)
                        .padding(.bottom, Spacing.s)
                }
                
                // 待办项列表
                ScrollView {
                    VStack(alignment: .leading, spacing: Spacing.xs) {
                        ForEach(sortedItems) { item in
                            TodoItemView(item: item, todo: todo)
                        }
                    }
                    .padding(.horizontal, Spacing.m)
                    .padding(.vertical, Spacing.s)
                }
                
                Spacer()
                
                // 添加新任务
                HStack {
                    if isAddingItem {
                        TextField("添加新任务...", text: $newItemText)
                            .textFieldStyle(.plain)
                            .font(.pinFlowBody)
                            .foregroundColor(.pinFlowTextPrimary)
                            .onSubmit {
                                addItem()
                            }
                    } else {
                        Button(action: {
                            withAnimation(.pinFlowStandard) {
                                isAddingItem = true
                            }
                        }) {
                            HStack {
                                Image(systemName: "plus")
                                    .font(.system(size: 12))
                                Text("添加新任务")
                                    .font(.pinFlowBody)
                            }
                            .foregroundColor(.pinFlowTextSecondary)
                            .frame(maxWidth: .infinity)
                            .frame(height: 32)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, Spacing.m)
                .padding(.vertical, Spacing.s)
                .background(Color.pinFlowHoverBackground.opacity(0.3))
                .cornerRadius(CornerRadius.small)
                .padding(.horizontal, Spacing.m)
                .padding(.bottom, Spacing.m)
            }
        }
        .onAppear {
            if todo == nil {
                // 创建新的待办组件
                let newTodo = TodoWidget()
                newTodo.baseWidget = widget
                modelContext.insert(newTodo)
                
                do {
                    try modelContext.save()
                } catch {
                    print("创建待办组件失败: \(error)")
                }
            }
        }
    }
    
    private func addItem() {
        guard !newItemText.trimmingCharacters(in: .whitespaces).isEmpty else {
            isAddingItem = false
            return
        }
        
        let todoWidget = todo ?? {
            let newTodo = TodoWidget()
            newTodo.baseWidget = widget
            modelContext.insert(newTodo)
            return newTodo
        }()
        
        let newItem = TodoItem(
            text: newItemText,
            order: todoWidget.items.count
        )
        todoWidget.items.append(newItem)
        modelContext.insert(newItem)
        
        newItemText = ""
        isAddingItem = false
        todoWidget.baseWidget?.touch()
        
        do {
            try modelContext.save()
        } catch {
            print("添加待办项失败: \(error)")
        }
    }
}

struct TodoItemView: View {
    @Bindable var item: TodoItem
    let todo: TodoWidget?
    @Environment(\.modelContext) private var modelContext
    @State private var isHovered = false
    
    var body: some View {
        HStack(spacing: Spacing.s) {
            // 复选框
            Button(action: toggleCompletion) {
                Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 16))
                    .foregroundColor(item.isCompleted ? .pinFlowSuccess : .pinFlowTextSecondary)
            }
            .buttonStyle(.plain)
            
            // 文本
            Text(item.text)
                .font(.pinFlowBody)
                .foregroundColor(item.isCompleted ? .pinFlowTextTertiary : .pinFlowTextPrimary)
                .strikethrough(item.isCompleted)
            
            Spacer()
            
            // 删除按钮（悬停时显示）
            if isHovered {
                Button(action: deleteItem) {
                    Image(systemName: "xmark")
                        .font(.system(size: 10))
                        .foregroundColor(.pinFlowTextSecondary)
                }
                .buttonStyle(.plain)
                .transition(.opacity)
            }
        }
        .padding(.horizontal, Spacing.m)
        .padding(.vertical, Spacing.xs)
        .frame(height: 32)
        .background(isHovered ? Color.pinFlowHoverBackground.opacity(0.5) : Color.clear)
        .cornerRadius(CornerRadius.small)
        .onHover { hovering in
            withAnimation(.pinFlowQuick) {
                isHovered = hovering
            }
        }
    }
    
    private func toggleCompletion() {
        withAnimation(.pinFlowStandard) {
            item.isCompleted.toggle()
            todo?.baseWidget?.touch()
        }
        
        do {
            try modelContext.save()
        } catch {
            print("更新待办项失败: \(error)")
        }
    }
    
    private func deleteItem() {
        withAnimation(.pinFlowStandard) {
            todo?.items.removeAll { $0.id == item.id }
            modelContext.delete(item)
            todo?.baseWidget?.touch()
        }
        
        do {
            try modelContext.save()
        } catch {
            print("删除待办项失败: \(error)")
        }
    }
}

