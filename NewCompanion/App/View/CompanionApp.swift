import SwiftUI

@main
struct CompanionApp: App {
    
    // MARK: Delegate
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    // MARK: Dependencies
    
    @StateObject var presenter = CompanionAppBuilder().presenter()

    // MARK: Body
    
    var body: some Scene {
        WindowGroup {
            ZStack {
                // Background
                backgroundView
                
                // Coordinator
                CompanionAppCoordinatorView(
                    flow: presenter.flow,
                    container: presenter.container
                )
                .id("CompanionAppCoordinatorView")
            }
            .id("App")
            .onFirstAppear(perform: presenter.onFirstAppear)
        }
    }
    
    // MARK: Views
    
    private var backgroundView: some View {
        Rectangle()
            .themeFill(.base)
            .ignoresSafeArea()
            .themeTrackable()
    }
}
