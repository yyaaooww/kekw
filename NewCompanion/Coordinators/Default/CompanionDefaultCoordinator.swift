import Foundation
import SwiftUI
import Swinject

final class CompanionDefaultCoordinator {
    
    // MARK: State
    
    @Published var path = NavigationPath()
    
    // MARK: Dependencies
    
    private let container: Container
    private weak var appCoordinator: CompanionAppCoordinator?
    
    // MARK: Init
    
    init(
        container: Container,
        appCoordinator: CompanionAppCoordinator
    ) {
        self.container = container
        self.appCoordinator = appCoordinator
    }
    
    // MARK: Common
    
    private func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    private func popToRoot() {
        guard !path.isEmpty else { return }
        path.removeLast(path.count)
    }
}

// MARK: - CompanionCoordinatorProtocol

extension CompanionDefaultCoordinator: CompanionCoordinatorProtocol {
    @ViewBuilder
    func route(to destination: CompanionDefaultCoordinatorRoutes) -> some View {
        switch destination {
        case let .home(route):
            CompanionHomeModuleFactory.makeModule(
                for: route,
                with: container,
                coordinator: self
            )
        case let .socket(route):
            CompanionSocketModuleFactory.makeModule(
                for: route,
                with: container,
                coordinator: self
            )
        case let .app(route):
            appCoordinator?.route(to: route)
        }
    }
}

// MARK: - CompanionHomeModuleCoordinatorProtocol

extension CompanionDefaultCoordinator: CompanionHomeModuleCoordinatorProtocol {
    func showSocketModule() {
        path.append(CompanionDefaultCoordinatorRoutes.home(.socketModule))
    }
    
    func showSettingsModule() {
        path.append(CompanionDefaultCoordinatorRoutes.home(.settingsModule))
    }
}

// MARK: - CompanionSocketModuleCoordinatorProtocol

extension CompanionDefaultCoordinator: CompanionSocketModuleCoordinatorProtocol {
    func closeSocketModule() {
        pop()
    }
    
    func showSocketMessageModule() {
        path.append(CompanionDefaultCoordinatorRoutes.socket(.socketMessageModule))
    }
}

// MARK: - CompanionSettingsModuleCoordinatorProtocol

extension CompanionDefaultCoordinator: CompanionSettingsModuleCoordinatorProtocol {
    func closeSettingsModule() {
        pop()
    }
}
