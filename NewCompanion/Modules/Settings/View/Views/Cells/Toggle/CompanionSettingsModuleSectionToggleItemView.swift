import SwiftUI
import Themes

struct CompanionSettingsModuleSectionToggleItemView: View {
    
    // MARK: Dependencies
    
    @ObservedObject private var viewModel: CompanionSettingsModuleToggleCellViewModel
    
    // MARK: Init
    
    init(viewModel: CompanionSettingsModuleToggleCellViewModel) {
        self.viewModel = viewModel
    }
    
    // MARK: Body
    
    var body: some View {
        HStack(alignment: .center, spacing: 10) {
            Image(uiImage: viewModel.icon ?? UIImage())
                .resizable()
                .frame(width: 18, height: 18)
                .foregroundStyle(.white)
                .padding(7)
                .themeBackground(.brandPrimary40)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            Text(viewModel.title ?? "")
                .font(.system(size: 14, weight: .medium, design: .monospaced))
                .themeTextColor(.base110)
            Spacer()
            Toggle(isOn: $viewModel.isOn, label: {})
                .themeTint(.brandPrimary40)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .contentShape(Rectangle())
    }
}
