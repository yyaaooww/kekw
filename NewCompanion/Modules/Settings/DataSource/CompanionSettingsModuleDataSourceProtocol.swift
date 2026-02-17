import Foundation

protocol CompanionSettingsModuleDataSourceProtocol {
    func sections(
        for settings: AppSettings?
    ) -> [CompanionSettingsModuleSectionViewModel]
}
