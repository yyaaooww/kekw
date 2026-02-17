import Foundation
import Themes
import ReactiveSwift

struct CompanionAppInteractor {
    
    // MARK: Dependencies
    
    private let themeService: ThemeServiceProtocol
    private let localStorageLoader: LocalCoreDataStorageLoaderProtocol
    private let appSettingsLocalRepository: AppSettingsLocalRepositoryProtocol
    
    // MARK: Init
    
    init(
        themeService: ThemeServiceProtocol,
        localStorageLoader: LocalCoreDataStorageLoaderProtocol,
        appSettingsLocalRepository: AppSettingsLocalRepositoryProtocol
    ) {
        self.themeService = themeService
        self.localStorageLoader = localStorageLoader
        self.appSettingsLocalRepository = appSettingsLocalRepository
    }
}

// MARK: - CompanionAppInteractorProtocol

extension CompanionAppInteractor: CompanionAppInteractorProtocol {
    func loadLocalStorageProducer() -> SignalProducer<Void, any Error> {
        localStorageLoader.loadStorageProducer.mapToVoid
    }
    
    var isDarkModeEnabledChangesProducer: SignalProducer<Bool?, Error> {
        appSettingsLocalRepository.isDarkModeEnabledChangesProducer
    }
    
    func setThemeOption(_ themeOption: ThemeOption) {
        themeService.persist(themeOption)
    }
    
    var appSettingsProducer: SignalProducer<AppSettings?, Error> {
        appSettingsLocalRepository.appSettingsProducer
    }
    
    func saveProducer(appSettings: AppSettings) -> SignalProducer<Void, any Error> {
        appSettingsLocalRepository.saveProducer(appSettings: appSettings)
    }
    
    func reloadLocalStorageProducer() -> SignalProducer<Void, Error> {
        localStorageLoader.reloadStorageProducer
    }
}
