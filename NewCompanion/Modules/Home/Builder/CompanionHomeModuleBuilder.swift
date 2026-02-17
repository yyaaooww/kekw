import Foundation
import SwiftUI
import Utilities
import Swinject

struct CompanionHomeModuleBuilder {
    
    // MARK: Dependencies
    
    private var container: Container
    private var coordinator: any CompanionHomeModuleCoordinatorProtocol
    
    // MARK: Init
    
    init(
        container: Container,
        coordinator: any CompanionHomeModuleCoordinatorProtocol
    ) {
        self.container = Container(parent: container)
        self.coordinator = coordinator
    }
    
    // MARK: Private
    
    private func presenter() -> CompanionHomeModulePresenter {
        let router = CompanionHomeModuleRouter(coordinator: coordinator)
        let interactor = CompanionHomeModuleInteractor()
        let presenter = CompanionHomeModulePresenter(router: router, interactor: interactor)
        return presenter
    }
    
    // MARK: Public
    
    func view() -> CompanionHomeModuleView<CompanionHomeModulePresenter> {
        CompanionHomeModuleView(presenter: presenter())
    }
}
