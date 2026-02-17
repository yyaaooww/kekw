import Foundation
import Utilities

enum CompanionHomeModuleRoute: String, Identifiable {
    
    // MARK: ID
    
    var id: String { rawValue }
    
    // MARK: Routes
    
    case socketModule
    case settingsModule
}

