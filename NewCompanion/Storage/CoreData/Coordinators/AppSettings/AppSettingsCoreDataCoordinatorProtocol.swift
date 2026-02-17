import Foundation
import CoreData

protocol AppSettingsCoreDataCoordinatorProtocol {
    @discardableResult
    func merge(
        _ model: AppSettings,
        in context: NSManagedObjectContext
    ) throws -> AppSettingsModel
}
