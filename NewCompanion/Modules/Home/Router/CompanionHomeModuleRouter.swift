import Foundation

final class CompanionHomeModuleRouter {
    
    // MARK: Dependencies
    
    private weak var coordinator: (any CompanionHomeModuleCoordinatorProtocol)?
    
    // MARK: Init
    
    init(coordinator: any CompanionHomeModuleCoordinatorProtocol) {
        self.coordinator = coordinator
    }
}

// MARK: - CompanionHomeModuleRouterProtocol

extension CompanionHomeModuleRouter: CompanionHomeModuleRouterProtocol {
    func showSocketModule() {
        coordinator?.showSocketModule()
    }
    
    func showSettingsModule() {
        coordinator?.showSettingsModule()
    }
}
