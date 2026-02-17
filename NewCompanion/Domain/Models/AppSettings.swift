import Foundation

struct AppSettings {
    let appInfo: GemAppInfo
    let isDarkModeEnabled: Bool
    
    static let `default` = AppSettings(
        appInfo: .default,
        isDarkModeEnabled: true
    )
}
