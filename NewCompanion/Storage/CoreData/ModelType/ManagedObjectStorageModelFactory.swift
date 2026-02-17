import Utilities
import Foundation

public enum ManagedObjectStorageModelFactory {
    public static var local: ManagedObjectStorageModel {
        .init(
            name: "LocalDataModel",
            bundle: Bundle.main,
            heavyWeightMigrations: [:]
        )
    }
}
