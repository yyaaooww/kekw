import Foundation
import SwiftUI
import Swinject

final class CompanionAppCoordinator {
    
    // MARK: Dependencies
    
    private let container: Container
    
    // MARK: Init
    
    init(container: Container) {
        self.container = container
    }
}

// MARK: - CompanionCoordinatorProtocol

extension CompanionAppCoordinator: CompanionCoordinatorProtocol {
    @ViewBuilder
    func route(to destination: CompanionAppCoordinatorRoutes) -> some View {
        switch destination {
        case .app:
            CompanionDefaultCoordinatorView(
                container: container,
                appCoordinator: self
            )
            .id(destination.id)
        case .logout:
            EmptyView()
        }
    }
}
