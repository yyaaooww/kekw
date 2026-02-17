import Foundation

enum CompanionAppCoordinatorRoutes: String, Identifiable {
    
    // MARK: ID
    
    var id: String { rawValue }
    
    // MARK: Flows
    
    case app = "appFlow"
    case logout = "logoutFlow"
}
