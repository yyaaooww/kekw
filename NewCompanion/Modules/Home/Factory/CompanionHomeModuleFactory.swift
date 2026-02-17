import Foundation
import SwiftUI
import Swinject
import Themes

struct CompanionHomeModuleFactory {
    typealias Coordinator = CompanionSocketModuleCoordinatorProtocol
    & CompanionSettingsModuleCoordinatorProtocol
    
    @ViewBuilder
    static func makeModule(
        for route: CompanionHomeModuleRoute,
        with container: Container,
        coordinator: any Coordinator
    ) -> some View {
        switch route {
        case .socketModule:
            CompanionSocketModuleBuilder(
                container: container,
                coordinator: coordinator
            )
            .view()
            .themeTrackable()
            .id(route)
        case .settingsModule:
            CompanionSettingsModuleBuilder(
                container: container,
                coordinator: coordinator
            )
            .view()
            .themeTrackable()
            .id(route)
        }
    }
}
