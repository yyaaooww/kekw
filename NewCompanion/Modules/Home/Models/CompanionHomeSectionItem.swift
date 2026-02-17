import Foundation
import UIKit
import Media

enum CompanionHomeSectionItem: String, Identifiable {
    public var id: String { rawValue }
    
    case socket
    case http
    case pushNotifications
    
    case keychain
    case userDefaults
    case application
    
    case settings
    
    var icon: UIImage {
        switch self {
        case .socket: CompanionMedia.homeConnection.image
        case .http: CompanionMedia.homeGlobe.image
        case .pushNotifications: CompanionMedia.homeBell.image
        
        case .keychain: CompanionMedia.homeKeyhole.image
        case .userDefaults: CompanionMedia.homeUser.image
        case .application: CompanionMedia.homeFolder.image
        
        case .settings: CompanionMedia.homeSettings.image
        }
    }
    
    var title: String {
        switch self {
        case .socket: "Socket"
        case .http: "HTTP"
        case .pushNotifications: "Push Notifications"
        
        case .keychain: "Keychain"
        case .userDefaults: "UserDefaults"
        case .application: "Application"
        
        case .settings: "Settings"
        }
    }
}
