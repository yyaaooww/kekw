import Foundation
import Utilities

enum CompanionSocketModuleRoute: Hashable, Identifiable {
    
    // MARK: ID
    
    var id: Int { hashValue }
    
    // MARK: Routes
    
    case socketMessageModule
}
