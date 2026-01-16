//
//  TimerView.swift
//  PinFlow
//
//  计时器组件视图
//

import SwiftUI
import SwiftData

struct TimerView: View {
    let widget: BaseWidget
    @State private var timer: Timer?
    
    @Environment(\.modelContext) private var modelContext
    @Query private var timers: [TimerWidget]
    
    private var timerWidget: TimerWidget? {
        timers.first { $0.baseWidget?.id == widget.id }
    }
    
    private var currentTime: TimeInterval {
        timerWidget?.currentTime ?? 1500
    }
    
    private var duration: TimeInterval {
        timerWidget?.duration ?? 1500
    }
    
    private var isRunning: Bool {
        timerWidget?.isRunning ?? false
    }
    
    private var progress: Double {
        guard duration > 0 else { return 0 }
        return 1.0 - (currentTime / duration)
    }
    
    var body: some View {
        FloatingContainer(widget: widget) {
            VStack(spacing: Spacing.l) {
                Spacer()
                
                // 圆形进度条
                ZStack {
                    // 背景圆环
                    Circle()
                        .stroke(Color.pinFlowTextTertiary.opacity(0.2), lineWidth: 8)
                    
                    // 进度圆环
                    Circle()
                        .trim(from: 0, to: progress)
                        .stroke(
                            isRunning ? Color.pinFlowAccent : Color.pinFlowTextSecondary,
                            style: StrokeStyle(lineWidth: 8, lineCap: .round)
                        )
                        .rotationEffect(.degrees(-90))
                        .animation(.linear(duration: 1), value: progress)
                    
                    // 时间显示
                    Text(timeString(from: currentTime))
                        .font(.pinFlowTimer)
                        .foregroundColor(.pinFlowTextPrimary)
                }
                .frame(width: 120, height: 120)
                
                // 控制按钮
                HStack(spacing: Spacing.s) {
                    if isRunning {
                        Button(action: pauseTimer) {
                            Image(systemName: "pause.fill")
                                .font(.system(size: 16))
                                .foregroundColor(.pinFlowTextPrimary)
                                .frame(width: 44, height: 44)
                                .background(Color.pinFlowHoverBackground)
                                .clipShape(Circle())
                        }
                        .buttonStyle(.plain)
                    } else {
                        Button(action: startTimer) {
                            Image(systemName: "play.fill")
                                .font(.system(size: 16))
                                .foregroundColor(.pinFlowTextPrimary)
                                .frame(width: 44, height: 44)
                                .background(Color.pinFlowHoverBackground)
                                .clipShape(Circle())
                        }
                        .buttonStyle(.plain)
                    }
                    
                    Button(action: resetTimer) {
                        Image(systemName: "arrow.clockwise")
                            .font(.system(size: 16))
                            .foregroundColor(.pinFlowTextPrimary)
                            .frame(width: 44, height: 44)
                            .background(Color.pinFlowHoverBackground)
                            .clipShape(Circle())
                    }
                    .buttonStyle(.plain)
                }
                
                // 状态文本
                Text("当前阶段: \(timerWidget?.type == .focus ? "专注" : "休息") (\(Int(duration / 60))分钟)")
                    .font(.pinFlowBodySmall)
                    .foregroundColor(.pinFlowTextSecondary)
                
                Spacer()
            }
            .padding(Spacing.l)
        }
        .onAppear {
            if timerWidget == nil {
                // 创建新的计时器组件
                let newTimer = TimerWidget()
                newTimer.baseWidget = widget
                modelContext.insert(newTimer)
                
                do {
                    try modelContext.save()
                } catch {
                    print("创建计时器组件失败: \(error)")
                }
            } else if isRunning {
                startTimer()
            }
        }
        .onDisappear {
            stopTimer()
        }
    }
    
    private func timeString(from seconds: TimeInterval) -> String {
        let minutes = Int(seconds) / 60
        let secs = Int(seconds) % 60
        return String(format: "%02d:%02d", minutes, secs)
    }
    
    private func startTimer() {
        guard let timerWidget = timerWidget else { return }
        
        timerWidget.isRunning = true
        timerWidget.baseWidget?.touch()
        
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            if timerWidget.currentTime > 0 {
                timerWidget.currentTime -= 1
                timerWidget.baseWidget?.touch()
            } else {
                // 计时结束
                timerWidget.isRunning = false
                stopTimer()
                
                // TODO: 显示完成通知
            }
            
            do {
                try modelContext.save()
            } catch {
                print("保存计时器状态失败: \(error)")
            }
        }
    }
    
    private func pauseTimer() {
        timerWidget?.isRunning = false
        stopTimer()
        
        do {
            try modelContext.save()
        } catch {
            print("暂停计时器失败: \(error)")
        }
    }
    
    private func resetTimer() {
        stopTimer()
        timerWidget?.currentTime = timerWidget?.duration ?? 1500
        timerWidget?.isRunning = false
        timerWidget?.baseWidget?.touch()
        
        do {
            try modelContext.save()
        } catch {
            print("重置计时器失败: \(error)")
        }
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
}

