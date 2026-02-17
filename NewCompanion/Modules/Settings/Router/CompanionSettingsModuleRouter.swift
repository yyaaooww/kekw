import Foundation
import SwiftUI

public final class CompanionSettingsModuleRouter {
    
    // MARK: Dependencies
    
    private weak var coordinator: (any CompanionSettingsModuleCoordinatorProtocol)?
    
    // MARK: Init
    
    init(coordinator: any CompanionSettingsModuleCoordinatorProtocol) {
        self.coordinator = coordinator
    }
}

extension CompanionSettingsModuleRouter: CompanionSettingsModuleRouterProtocol {
    public func closeSettingsModule() {
        coordinator?.closeSettingsModule()
    }
}
