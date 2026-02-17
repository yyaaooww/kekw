import Foundation
import Swinject
import Themes

public struct CommonAssembly: Assembly {

    // MARK: Assemble
    
    public func assemble(container: Container) {
        
        // MARK: Themes
        
        container.register(ThemeServiceProtocol.self) { _ in
            ThemeService(sharedAppGroupID: Constants.PlistKey.infoFor(key: .sharedAppGroupId))
        }.inObjectScope(.container)
    }
}
