import Foundation
import SwiftUI

public final class CompanionSocketModuleRouter {
    
    // MARK: Dependencies
    
    private weak var coordinator: (any CompanionSocketModuleCoordinatorProtocol)?
    
    // MARK: Init
    
    init(coordinator: any CompanionSocketModuleCoordinatorProtocol) {
        self.coordinator = coordinator
    }
}

extension CompanionSocketModuleRouter: CompanionSocketModuleRouterProtocol {
    public func showSocketMessage() {
        coordinator?.showSocketMessageModule()
    }
    
    public func closeSocketModule() {
        coordinator?.closeSocketModule()
    }
}
