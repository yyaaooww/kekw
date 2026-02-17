import SwiftUI

public protocol CompanionCoordinatorProtocol: ObservableObject {
    associatedtype SomeView: View
    associatedtype DestinationRoutes: Hashable
    
    func route(to destination: DestinationRoutes) -> SomeView
}
