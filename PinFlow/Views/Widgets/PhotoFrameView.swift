//
//  PhotoFrameView.swift
//  PinFlow
//
//  相框组件视图
//

import SwiftUI
import SwiftData

struct PhotoFrameView: View {
    let widget: BaseWidget
    @State private var isDraggingOver = false
    
    @Environment(\.modelContext) private var modelContext
    @Query private var photoFrames: [PhotoFrameWidget]
    
    private var photoFrame: PhotoFrameWidget? {
        photoFrames.first { $0.baseWidget?.id == widget.id }
    }
    
    private var imagePath: String? {
        photoFrame?.imagePath
    }
    
    private var displayMode: DisplayMode {
        photoFrame?.mode ?? .aspectFit
    }
    
    var body: some View {
        FloatingContainer(widget: widget) {
            ZStack {
                if let imagePath = imagePath, let nsImage = NSImage(contentsOfFile: imagePath) {
                    // 显示图片
                    Image(nsImage: nsImage)
                        .resizable()
                        .aspectRatio(contentMode: displayMode == .aspectFit ? .fit : .fill)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .clipped()
                        .cornerRadius(CornerRadius.medium)
                        .padding(Spacing.m)
                } else {
                    // 占位符
                    VStack(spacing: Spacing.m) {
                        Image(systemName: "photo")
                            .font(.system(size: 48))
                            .foregroundColor(.pinFlowTextTertiary)
                        
                        Text("拖拽图片到此处")
                            .font(.pinFlowBodySmall)
                            .foregroundColor(.pinFlowTextTertiary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .overlay(
                        RoundedRectangle(cornerRadius: CornerRadius.medium)
                            .stroke(
                                isDraggingOver ? Color.pinFlowAccent : Color.pinFlowTextTertiary,
                                style: StrokeStyle(lineWidth: 2, dash: [5])
                            )
                    )
                    .padding(Spacing.m)
                }
            }
        }
        .onDrop(of: [.fileURL], isTargeted: $isDraggingOver) { providers in
            handleDrop(providers: providers)
        }
        .onAppear {
            if photoFrame == nil {
                // 创建新的相框组件
                let newPhotoFrame = PhotoFrameWidget()
                newPhotoFrame.baseWidget = widget
                modelContext.insert(newPhotoFrame)
                
                do {
                    try modelContext.save()
                } catch {
                    print("创建相框组件失败: \(error)")
                }
            }
        }
    }
    
    private func handleDrop(providers: [NSItemProvider]) -> Bool {
        guard let provider = providers.first else { return false }
        
        provider.loadItem(forTypeIdentifier: "public.file-url", options: nil) { item, error in
            guard let data = item as? Data,
                  let url = URL(dataRepresentation: data, relativeTo: nil) else {
                return
            }
            
            // 验证文件格式
            let allowedExtensions = ["jpg", "jpeg", "png", "heic", "gif"]
            guard allowedExtensions.contains(url.pathExtension.lowercased()) else {
                return
            }
            
            // 验证文件大小（10MB）
            if let fileSize = try? FileManager.default.attributesOfItem(atPath: url.path)[.size] as? Int64,
               fileSize > 10 * 1024 * 1024 {
                return
            }
            
            // 保存图片路径
            Task { @MainActor in
                let photoFrameWidget = photoFrame ?? {
                    let newPhotoFrame = PhotoFrameWidget()
                    newPhotoFrame.baseWidget = widget
                    modelContext.insert(newPhotoFrame)
                    return newPhotoFrame
                }()
                
                photoFrameWidget.imagePath = url.path
                photoFrameWidget.baseWidget?.touch()
                
                do {
                    try modelContext.save()
                } catch {
                    print("保存图片路径失败: \(error)")
                }
            }
        }
        
        return true
    }
}

