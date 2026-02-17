import Foundation
import CoreData

struct AppSettingsCoreDataCoordinator {}

// MARK: - AppSettingsCoreDataCoordinatorProtocol

extension AppSettingsCoreDataCoordinator: AppSettingsCoreDataCoordinatorProtocol {
    @discardableResult
    func merge(
        _ model: AppSettings,
        in context: NSManagedObjectContext
    ) throws -> AppSettingsModel {
        let request: NSFetchRequest<AppSettingsModel> = AppSettingsModel.fetchRequest()
        let object = try context.fetch(request).first ?? AppSettingsModel(context: context)
        object.isDarkModeEnabled = model.isDarkModeEnabled
        object.currentApp = model.appInfo.app.code
        return object
    }
}
