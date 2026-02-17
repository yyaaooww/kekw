import Foundation
import Themes
import ReactiveSwift

protocol CompanionSettingsModuleInteractorProtocol {
    func appSettingsProducer() -> SignalProducer<AppSettings?, any Error>
    
    func saveProducer(isDarkModeEnabled: Bool) -> SignalProducer<Void, Error>
    
    func setThemeOption(_ themeOption: ThemeOption)
    
    func currentAppChangesProducer() -> SignalProducer<GemApp?, any Error>
    func saveProducer(currentApp: GemApp) -> SignalProducer<Void, Error>
}
