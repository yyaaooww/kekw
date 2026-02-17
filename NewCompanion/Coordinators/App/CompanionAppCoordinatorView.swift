import SwiftUI
import Themes
import Swinject

struct CompanionAppCoordinatorView: View {

    // MARK: Dependenceise
    
    @StateObject var container: Container
    @StateObject var coordinator: CompanionAppCoordinator
    
    // MARK: State
    
    @State var flow: CompanionAppCoordinatorRoutes
    
    // MARK: Init
    
    init(flow: CompanionAppCoordinatorRoutes, container: Container) {
        self.flow = flow
        
        _container = .init(wrappedValue: container)
        _coordinator = .init(wrappedValue: CompanionAppCoordinator(container: container))
    }
    
    // MARK: Body
    
    var body: some View {
        coordinator.route(to: flow)
    }
}
