import Utilities

// For Swinject
public protocol LocalCoreDataStorageProtocol: CoreDataStorageProtocol {}
extension AutoUpdatingViewContextCoreDataStorage: LocalCoreDataStorageProtocol {}
