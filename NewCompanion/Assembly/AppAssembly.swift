import Swinject
import Utilities

public struct AppAssembly: Assembly {

    // MARK: Assemble
    
    public func assemble(container: Container) {
        LocalStorageAssembly().assemble(container: container)
        CommonAssembly().assemble(container: container)
    }
}
