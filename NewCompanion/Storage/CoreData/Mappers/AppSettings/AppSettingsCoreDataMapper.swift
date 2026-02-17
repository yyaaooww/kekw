import Foundation

struct AppSettingsCoreDataMapper: EntityMapperProtocol {
    public typealias Entity = AppSettingsModel
    public typealias MappedEntity = AppSettings
    
    public func map(_ entity: Entity) throws -> MappedEntity {
        if
            let appID = entity.currentApp,
            let gemApp = GemApp(rawValue: appID)
        {
            return .init(
                appInfo: GemAppInfo(app: gemApp),
                isDarkModeEnabled: entity.isDarkModeEnabled
            )
        }
        
        return .init(
            appInfo: GemAppInfo(app: GemApp.coWork),
            isDarkModeEnabled: entity.isDarkModeEnabled
        )
    }
}
