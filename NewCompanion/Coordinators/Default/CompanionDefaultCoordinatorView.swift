import SwiftUI
import Themes
import Swinject

struct CompanionDefaultCoordinatorView: View {

    // MARK: Dependenceise
    
    @StateObject var container: Container
    @StateObject var coordinator: CompanionDefaultCoordinator
    
    // MARK: Init
    
    init(container: Container, appCoordinator: CompanionAppCoordinator) {
        _container = .init(wrappedValue: container)
        _coordinator = .init(
            wrappedValue: CompanionDefaultCoordinator(
                container: container,
                appCoordinator: appCoordinator
            )
        )
    }
    
    // MARK: Body
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            CompanionHomeModuleBuilder(
                container: container,
                coordinator: coordinator
            )
            .view()
            .id("HomeModule")
            .themeTrackable()
            .navigationDestination(for: CompanionDefaultCoordinatorRoutes.self) { destination in
                coordinator.route(to: destination)
            }
        }
    }
}
