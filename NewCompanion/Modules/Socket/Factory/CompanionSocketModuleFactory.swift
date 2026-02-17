import Foundation
import SwiftUI
import Swinject

struct CompanionSocketModuleFactory {
    typealias Coordinator = CompanionSocketModuleCoordinatorProtocol
    
    @ViewBuilder
    static func makeModule(
        for route: CompanionSocketModuleRoute,
        with container: Container,
        coordinator: any Coordinator
    ) -> some View {
        switch route {
        case .socketMessageModule:
            EmptyView()
        }
    }
}
