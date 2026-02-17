import Foundation
import Swinject

struct CompanionSocketModuleBuilder {
    
    // MARK: Dependencies
    
    private let container: Container
    private let coordinator: any CompanionSocketModuleCoordinatorProtocol
    
    // MARK: Init
    
    init(
        container: Container,
        coordinator: any CompanionSocketModuleCoordinatorProtocol
    ) {
        self.container = Container(parent: container)
        self.coordinator = coordinator
    }
    
    // MARK: Private
    
    private func presenter() -> CompanionSocketModulePresenter {
        let router = CompanionSocketModuleRouter(coordinator: coordinator)
        let interactor = CompanionSocketModuleInteractor()
        let presenter = CompanionSocketModulePresenter(router: router, interactor: interactor)
        return presenter
    }
    
    // MARK: Public
    
    func view() -> CompanionSocketModuleView<CompanionSocketModulePresenter> {
        CompanionSocketModuleView(presenter: presenter())
    }
}


