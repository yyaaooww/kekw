import UIKit
import DomainCommon
import Swinject
import Themes

class AppDelegate: UIResponder, UIApplicationDelegate {

    // MARK: App
    
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        CommonEnvironment.applicationKind = .coWork
        return true
    }
}
