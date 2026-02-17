import Foundation
import UIKit

enum CompanionSettingsModuleCellViewModelKind {
    // MARK: ID
    
    var id : String {
        switch self {
        case let .menu(viewModel): viewModel.id
        case let .toggle(viewModel): viewModel.id
        }
    }
    
    // MARK: Kinds
    
    case menu(viewModel: CompanionSettingsModuleMenuCellViewModel)
    case toggle(viewModel: CompanionSettingsModuleToggleCellViewModel)
}

final class CompanionSettingsModuleCellViewModel: Identifiable {

    var id: String {
        settingsKind.id
    }
    
    let settingsKind: CompanionSettingsSectionItem
    let viewModelKind: CompanionSettingsModuleCellViewModelKind
    
    init(
        settingsKind: CompanionSettingsSectionItem,
        viewModelKind: CompanionSettingsModuleCellViewModelKind
    ) {
        self.settingsKind = settingsKind
        self.viewModelKind = viewModelKind
    }
}
