import Foundation
import ReactiveSwift

protocol AppSettingsLocalRepositoryProtocol: AnyObject {
    var appSettingsProducer: SignalProducer<AppSettings?, any Error> { get }
    func saveProducer(appSettings: AppSettings) -> SignalProducer<Void, Error>
    
    var isDarkModeEnabledChangesProducer: SignalProducer<Bool?, Error> { get }
    var isDarkModeEnabledProducer: SignalProducer<Bool?, Error> { get }
    func saveProducer(isDarkModeEnabled: Bool) -> SignalProducer<Void, Error>
    
    var currentAppChangesProducer: SignalProducer<GemApp?, Error> { get }
    func saveProducer(currentApp: GemApp) -> SignalProducer<Void, Error>
}
