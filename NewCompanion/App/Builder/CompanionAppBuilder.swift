import Foundation
import Swinject
import Themes

struct CompanionAppBuilder {
    
    // MARK: Dependencies
    
    let container = Container()
    
    // MARK: Presenter
    
    func presenter() -> CompanionAppPresenter {
        AppAssembly().assemble(container: container)
        
        let interactor = CompanionAppInteractor(
            themeService: container.resolve(ThemeServiceProtocol.self)!,
            localStorageLoader: container.resolve(LocalCoreDataStorageLoaderProtocol.self)!,
            appSettingsLocalRepository: container.resolve(AppSettingsLocalRepositoryProtocol.self)!
        )
        let presenter = CompanionAppPresenter(
            interactor: interactor,
            container: container
        )
        
        return presenter
    }
}
