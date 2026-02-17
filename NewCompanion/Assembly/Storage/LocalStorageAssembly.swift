import Swinject
import Utilities
import Foundation
import ServicesCommon

public struct LocalStorageAssembly {
    
    // MARK: Storages
    
    private func registerStorages(in container: Container) {
        container.register(LocalCoreDataStorageProtocol.self) { resolver in
            let fileURL = FileManager.default
                .urls(for: .applicationSupportDirectory, in: .userDomainMask)
                .first!
                .appendingPathComponent("LocalDataModel")
                .appendingPathExtension("sqlite")
            return AutoUpdatingViewContextCoreDataStorage(
                storageKind: .persistent(fileURL, ManagedObjectStorageModelFactory.local),
                logger: nil,
                analyticsService: nil,
                transactionType: .main
            )
        }.inObjectScope(.container)
        
        container.register(LocalCoreDataStorageLoaderProtocol.self) { resolver in
            CoreDataStorageLoader(storage: resolver.resolve(LocalCoreDataStorageProtocol.self)!)
        }.inObjectScope(.container)
    }
    
    // MARK: Repositories
    
    private func registerRepositories(in container: Container) {
        container.register(AppSettingsLocalRepositoryProtocol.self) { resolver in
            AppSettingsLocalRepository(
                storage: resolver.resolve(LocalCoreDataStorageProtocol.self)!,
                mapper: AppSettingsCoreDataMapper(),
                coordinator: AppSettingsCoreDataCoordinator()
            )
        }
    }
}

// MARK: - Assembly

extension LocalStorageAssembly: Assembly {
    public func assemble(container: Container) {
        registerStorages(in: container)
        registerRepositories(in: container)
    }
}
