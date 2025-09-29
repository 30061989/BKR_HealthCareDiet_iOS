import SwiftUI

struct ToastModel: Equatable {
    let message: String?
    let type: ToastType
}

struct ToastView: View {
    let message: String
    let type: ToastType
    @Binding var isShowing: Bool
    
    var body: some View {
        HStack {
            Image(systemName: type.iconName)
                .foregroundColor(type.iconColor)
            
            Text(message)
                .foregroundColor(type.textColor)
                .font(.body)
            
            Spacer()
        }
        .padding()
        .background(type.backgroundColor)
        .cornerRadius(10)
        .shadow(radius: 5)
        .padding(.horizontal)
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                withAnimation(.easeInOut(duration: 0.3)) {
                    isShowing = false
                }
            }
        }
    }
}

enum ToastType {
    case success
    case error
    case warning
    case info
    
    var backgroundColor: Color {
        switch self {
        case .success:
            return .green.opacity(0.9)
        case .error:
            return .red.opacity(0.9)
        case .warning:
            return .orange.opacity(0.9)
        case .info:
            return .blue.opacity(0.9)
        }
    }
    
    var textColor: Color {
        return .white
    }
    
    var iconColor: Color {
        return .white
    }
    
    var iconName: String {
        switch self {
        case .success:
            return "checkmark.circle.fill"
        case .error:
            return "xmark.circle.fill"
        case .warning:
            return "exclamationmark.triangle.fill"
        case .info:
            return "info.circle.fill"
        }
    }
}

struct ToastViewModifier: ViewModifier {
    @Binding var toastModel: ToastModel?
    
    func body(content: Content) -> some View {
        ZStack {
            content
            
            if let toast = toastModel {
                VStack {
                    Spacer()
                    ToastView(
                        message: toast.message ?? "",
                        type: toast.type,
                        isShowing: Binding(
                            get: { toast.message != nil },
                            set: { if !$0 { toastModel = nil } }
                        )
                    )
                }
                .transition(.move(edge: .bottom).combined(with: .opacity))
                .animation(.easeInOut(duration: 0.3), value: toast)
            }
        }
    }
}

extension View {
    func toastView(toast: Binding<ToastModel?>) -> some View {
        modifier(ToastViewModifier(toastModel: toast))
    }
}

#Preview {
    VStack(spacing: 20) {
        Text("Content")
            .toastView(toast: .constant(.init(message: "This is a success message", type: .info)))
    }
}
