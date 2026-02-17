import Foundation

enum CompanionDefaultCoordinatorRoutes: Hashable {
    case app(CompanionAppCoordinatorRoutes)
    case home(CompanionHomeModuleRoute)
    case socket(CompanionSocketModuleRoute)
}

