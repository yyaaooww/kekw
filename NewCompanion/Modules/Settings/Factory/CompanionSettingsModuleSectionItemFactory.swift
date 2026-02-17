import SwiftUI

struct CompanionSettingsModuleSectionItemFactory {
    @ViewBuilder
    static func makeItem(
        by item: CompanionSettingsModuleCellViewModel
    ) -> some View {
        switch item.viewModelKind {
        case let .menu(viewModel):
            CompanionSettingsModuleSectionMenuItemView(
                viewModel: viewModel
            )
            .id(viewModel.id)
        case let .toggle(viewModel):
            CompanionSettingsModuleSectionToggleItemView(
                viewModel: viewModel
            )
            .id(viewModel.id)
        }
    }
}
