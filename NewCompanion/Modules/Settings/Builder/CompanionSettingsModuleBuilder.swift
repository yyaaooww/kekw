import Foundation
import Swinject
import Themes

struct CompanionSettingsModuleBuilder {
    
    // MARK: Dependencies
    
    private let container: Container
    private let coordinator: any CompanionSettingsModuleCoordinatorProtocol
    
    // MARK: Init
    
    init(
        container: Container,
        coordinator: any CompanionSettingsModuleCoordinatorProtocol
    ) {
        self.container = Container(parent: container)
        self.coordinator = coordinator
    }
    
    // MARK: Private
    
    private func presenter() -> CompanionSettingsModulePresenter {
        let container = Container(parent: container)
        
        let dataSource = CompanionSettingsModuleDataSource()
        let themeService = container.resolve(ThemeServiceProtocol.self)!
        let appSettingsRepository = container.resolve(AppSettingsLocalRepositoryProtocol.self)!
        
        let router = CompanionSettingsModuleRouter(coordinator: coordinator)
        let interactor = CompanionSettingsModuleInteractor(
            themeService: themeService,
            appSettingsRepository: appSettingsRepository
        )
        let presenter = CompanionSettingsModulePresenter(
            router: router,
            interactor: interactor,
            dataSource: dataSource
        )
        
        dataSource.delegate = presenter
        
        return presenter
    }
    
    // MARK: Public
    
    func view() -> CompanionSettingsModuleView<CompanionSettingsModulePresenter> {
        CompanionSettingsModuleView(presenter: presenter())
    }
}
