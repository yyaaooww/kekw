import Foundation
import ServicesCommon

public protocol LocalCoreDataStorageLoaderProtocol: CoreDataStorageLoaderProtocol {}
extension CoreDataStorageLoader: LocalCoreDataStorageLoaderProtocol {}
