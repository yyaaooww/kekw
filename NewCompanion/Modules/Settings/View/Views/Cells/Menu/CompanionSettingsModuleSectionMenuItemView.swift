import SwiftUI
import Themes
import Media

struct CompanionSettingsModuleSectionMenuItemView: View {
    
    // MARK: Dependencies
    
    @ObservedObject private var viewModel: CompanionSettingsModuleMenuCellViewModel
    
    // MARK: Init
    
    init(viewModel: CompanionSettingsModuleMenuCellViewModel) {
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
            Menu {
                ForEach(viewModel.options, id: \.code) { option in
                    Button {
                        viewModel.selectedOption = option
                    } label: {
                        menuOption(title: option.title)
                    }
                }
            } label: {
                menuOption(title: viewModel.selectedOption.title)
            }
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .contentShape(Rectangle())
    }
    
    // MARK: ViewBuilders
    
    @ViewBuilder
    private func menuOption(title: String) -> some View {
        HStack(alignment: .center, spacing: 0) {
            Text(title)
                .font(.system(size: 14, weight: .medium, design: .monospaced))
                .themeTint(.brandPrimary40)
            Image(uiImage: CompanionMedia.settingsMenuArrow.image)
                .resizable()
                .frame(width: 24, height: 24)
                .themeTint(.brandPrimary40)
        }
    }
}
