import Foundation
import Themes
import ReactiveSwift

protocol CompanionAppInteractorProtocol {
    func loadLocalStorageProducer() -> SignalProducer<Void, any Error>
    func reloadLocalStorageProducer() -> SignalProducer<Void, Error>
    
    var isDarkModeEnabledChangesProducer: SignalProducer<Bool?, Error> { get }
    func setThemeOption(_ themeOption: ThemeOption)
    
    var appSettingsProducer: SignalProducer<AppSettings?, Error> { get }
    func saveProducer(appSettings: AppSettings) -> SignalProducer<Void, any Error>
}
