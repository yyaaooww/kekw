import Foundation
import CoreData
import ReactiveSwift
import Utilities

final class AppSettingsLocalRepository {
    
    // MARK: Storage
    
    private let storage: LocalCoreDataStorageProtocol
    private let mapper: AppSettingsCoreDataMapper
    private let coordinator: AppSettingsCoreDataCoordinatorProtocol
    private let scheduler = UIScheduler()
    
    // MARK: Init
    
    init(
        storage: LocalCoreDataStorageProtocol,
        mapper: AppSettingsCoreDataMapper,
        coordinator: AppSettingsCoreDataCoordinatorProtocol
    ) {
        self.storage = storage
        self.mapper = mapper
        self.coordinator = coordinator
    }
}

// MARK: - AppSettingsLocalRepositoryProtocol

extension AppSettingsLocalRepository: AppSettingsLocalRepositoryProtocol {
    var appSettingsProducer: SignalProducer<AppSettings?, any Error> {
        let request: NSFetchRequest<AppSettingsModel> = AppSettingsModel.fetchRequest()
        request.returnsObjectsAsFaults = false

        return storage.fetchInBackgroundProducer { [mapper] context in
            try context.fetch(request).first.flatMap {
                try mapper.map($0)
            }
        }
    }
    
    func saveProducer(appSettings: AppSettings) -> SignalProducer<Void, any Error> {
        storage.saveInBackgroundProducer { [coordinator] context in
            try coordinator.merge(appSettings, in: context)
        }
    }
    
    var isDarkModeEnabledChangesProducer: SignalProducer<Bool?, any Error> {
        let request: NSFetchRequest<AppSettingsModel> = AppSettingsModel.fetchRequest()
        request.returnsObjectsAsFaults = false
        
        return FetchedObjectObserver
            .objectChangesProducer(with: request, in: storage)
            .attemptMap { object, _ in
                object?.isDarkModeEnabled
            }
            .start(on: scheduler)
    }
    
    var isDarkModeEnabledProducer: SignalProducer<Bool?, any Error> {
        let request: NSFetchRequest<AppSettingsModel> = AppSettingsModel.fetchRequest()
        request.returnsObjectsAsFaults = false

        return storage.fetchInBackgroundProducer { [mapper] context in
            try context.fetch(request).first.flatMap {
                try mapper.map($0).isDarkModeEnabled
            }
        }
    }
    
    func saveProducer(isDarkModeEnabled: Bool) -> SignalProducer<Void, any Error> {
        storage.saveInBackgroundProducer { context in
            let request: NSFetchRequest<AppSettingsModel> = AppSettingsModel.fetchRequest()
            let object = try context.fetch(request).first ?? AppSettingsModel(context: context)
            object.isDarkModeEnabled = isDarkModeEnabled
        }
    }
    
    var currentAppChangesProducer: SignalProducer<GemApp?, any Error> {
        let request: NSFetchRequest<AppSettingsModel> = AppSettingsModel.fetchRequest()
        request.returnsObjectsAsFaults = false
        
        return FetchedObjectObserver
            .objectChangesProducer(with: request, in: storage)
            .attemptMap { object, _ in
                // TODO: Сделать через маппер
                guard
                    let appID = object?.currentApp,
                    let app = GemApp(rawValue: appID)
                else {
                    return nil
                }
                
                return app
            }
            .start(on: scheduler)
    }
    
    func saveProducer(currentApp: GemApp) -> SignalProducer<Void, any Error> {
        storage.saveInBackgroundProducer { context in
            let request: NSFetchRequest<AppSettingsModel> = AppSettingsModel.fetchRequest()
            let object = try context.fetch(request).first ?? AppSettingsModel(context: context)
            object.currentApp = currentApp.rawValue
        }
    }
}
