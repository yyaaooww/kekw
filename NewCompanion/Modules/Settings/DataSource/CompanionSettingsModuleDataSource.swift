import Foundation
import Media
import UIKit

enum CompanionSettingsSection: Identifiable {
    case testing
    case appearence
    
    var id: String {
        title
    }
    
    var title: String {
        switch self {
        case .testing: "Testing"
        case .appearence: "Appearence"
        }
    }
    
    var items: [CompanionSettingsSectionItem] {
        switch self {
        case .testing:
            [.app, .environment]
        case .appearence:
            [.darkMode]
        }
    }
}

enum CompanionSettingsSectionItem: Identifiable {
    case app
    case darkMode
    case environment
    
    var id: String {
        switch self {
        case .app: "currentApp"
        case .darkMode: "darkMode"
        case .environment: "environment"
        }
    }
    
    var title: String? {
        switch self {
        case .app: "App"
        case .darkMode: "Dark mode"
        case .environment: "Environment"
        }
    }
    
    var icon: UIImage? {
        switch self {
        case .app: CompanionMedia.settingsApple.image
        case .darkMode: CompanionMedia.settingsMoon.image
        case .environment: CompanionMedia.settingsBox.image
        }
    }
}

final class CompanionSettingsModuleDataSource {
    
    // MARK: Properties
    
    private let scheme: [CompanionSettingsSection] = [
        .testing,
        .appearence
    ]
    
    // MARK: Delegate
    
    weak var delegate: CompanionSettingsModuleCellDelegate?
    
    // MARK: Mappers
    
    private func map(
        sections: [CompanionSettingsSection],
        with settings: AppSettings,
    ) -> [CompanionSettingsModuleSectionViewModel] {
        sections.map {
            .init(
                id: $0.id,
                title: $0.title,
                items: $0.items.map {
                    map(item: $0, with: settings)
                }
            )
        }
    }
    
    private func map(
        item: CompanionSettingsSectionItem,
        with settings: AppSettings
    ) -> CompanionSettingsModuleCellViewModel {
        switch item {
        case .app:
            .init(
                settingsKind: item,
                viewModelKind: .menu(
                    viewModel: .init(
                        id: item.id,
                        kind: item,
                        title: item.title,
                        icon: item.icon,
                        selectedOption: settings.appInfo.app,
                        delegate: delegate
                    )
                )
            )
        case .darkMode:
            .init(
                settingsKind: item,
                viewModelKind: .toggle(
                    viewModel: .init(
                        id: item.id,
                        kind: item,
                        title: item.title,
                        icon: item.icon,
                        isOn: settings.isDarkModeEnabled,
                        delegate: delegate
                    )
                )
            )
        case .environment:
                .init(
                    settingsKind: item,
                    viewModelKind: .toggle(
                        viewModel: .init(
                            id: item.id,
                            kind: item,
                            title: item.title,
                            icon: item.icon,
                            isOn: false,
                            delegate: delegate
                        )
                    )
                )
        }
    }
}

// MARK: - CompanionSettingsModuleDataSourceProtocol

extension CompanionSettingsModuleDataSource: CompanionSettingsModuleDataSourceProtocol {
    func sections(
        for settings: AppSettings?,
    ) -> [CompanionSettingsModuleSectionViewModel] {
        guard let settings else { return [] }
        return map(sections: scheme, with: settings)
    }
}
