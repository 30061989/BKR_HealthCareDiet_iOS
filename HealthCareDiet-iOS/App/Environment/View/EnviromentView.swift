import SwiftUI
import Resolver

struct EnvironmentView: View {
    @StateObject private var viewModel = EnvironmentViewModel()
    @EnvironmentObject var appRouter: AppRouter
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 20) {
                headerView
                VStack(spacing: 15) {
                    ipAddressInputSection
                    ipHistorySection
                    connectButtonSection
                    Spacer()
                }
            }
        }
        .navigationTitle("Environment")
        .overlay(alignment: .center) {
            if viewModel.isLoading {
                ProgressView()
                    .scaleEffect(0.8)
            }
        }
        .onAppear {
            viewModel.onConnectionSuccess = {
                appRouter.setRoot(.login)
            }
        }
    }
}

// MARK: - View Components
extension EnvironmentView {
    
    private var headerView: some View {
        Text("Environment Configuration")
            .font(.title2)
            .fontWeight(.bold)
            .padding(.top, 20)
    }
    
    private var ipAddressInputSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("IP Address Input")
                .font(.headline)
                .foregroundColor(.primary)
            
            CommonTextField(
                text: $viewModel.ipAddress,
                errorMsg: $viewModel.ipAddressError,
                placeholder: "Enter IP Address (e.g., 192.168.1.100:8000)"
            )
            .onChange(of: viewModel.ipAddress) { newValue in
                viewModel.validateIPAddress(newValue)
            }
        }
        .padding(.horizontal, 20)
    }
    
    private var ipHistorySection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("IP Address History")
                .font(.headline)
                .foregroundColor(.primary)
            
            ScrollView(showsIndicators: false) {
                LazyVStack(spacing: 8) {
                    if viewModel.ipHistory.isEmpty {
                        emptyHistoryView
                    } else {
                        historyListView
                    }
                }
            }
            .padding(.top, 12)
            .frame(height: 500)
            .background(Color.gray.opacity(0.05))
            .cornerRadius(10)
        }
        .padding(.horizontal, 20)
    }
    
    private var emptyHistoryView: some View {
        Text("No history available")
            .foregroundColor(.gray)
            .italic()
            .frame(maxWidth: .infinity, alignment: .center)
            .padding(.vertical, 20)
    }
    
    private var historyListView: some View {
        ForEach(viewModel.ipHistory, id: \.self) { ip in
            historyItemView(ip: ip)
        }
    }
    
    private func historyItemView(ip: String) -> some View {
        HStack {
            Text(ip)
                .font(.system(.body, design: .monospaced))
                .foregroundColor(.primary)
            
            Spacer()
            
            Button("Use") {
                viewModel.useHistoryIP(ip)
            }
            .buttonStyle(.bordered)
            .controlSize(.small)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Color.gray.opacity(0.1))
        .cornerRadius(8)
    }
    
    private var connectButtonSection: some View {
        CommonButton("Connect") {
            handleConnect()
        }
        .padding([.leading, .trailing], 16)
    }
}

// MARK: - Actions
extension EnvironmentView {
    
    private func handleConnect() {
        viewModel.connectToServer()
    }
}

// MARK: - Preview
#Preview {
    EnvironmentView()
        .environmentObject(AppRouter.shared)
}
