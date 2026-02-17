import Foundation
import Themes
import ReactiveSwift

struct CompanionSettingsModuleInteractor {
    
    // MARK: Dependencies
    
    private let themeService: ThemeServiceProtocol
    private let appSettingsRepository: AppSettingsLocalRepositoryProtocol

    // MARK: Init
    
    init(
        themeService: ThemeServiceProtocol,
        appSettingsRepository: AppSettingsLocalRepositoryProtocol
    ) {
        self.themeService = themeService
        self.appSettingsRepository = appSettingsRepository
    }
}

// MARK: - CompanionSettingsModuleInteractorProtocol

extension CompanionSettingsModuleInteractor: CompanionSettingsModuleInteractorProtocol {
    func appSettingsProducer() -> SignalProducer<AppSettings?, any Error> {
        appSettingsRepository.appSettingsProducer
    }
    
    func saveProducer(isDarkModeEnabled: Bool) -> SignalProducer<Void, Error> {
        appSettingsRepository.saveProducer(isDarkModeEnabled: isDarkModeEnabled)
    }
    
    func setThemeOption(_ themeOption: ThemeOption) {
        themeService.persist(themeOption)
    }
    
    func currentAppChangesProducer() -> SignalProducer<GemApp?, any Error> {
        appSettingsRepository.currentAppChangesProducer
    }
    
    func saveProducer(currentApp: GemApp) -> SignalProducer<Void, Error> {
        appSettingsRepository.saveProducer(currentApp: currentApp)
    }
}
