import Foundation
import Combine

final class CompanionHomeModulePresenter {
    
    // MARK: Dependencies
    
    private let router: CompanionHomeModuleRouterProtocol
    private let interactor: CompanionHomeModuleInteractorProtocol
    
    // MARK: Init
    
    init(
        router: CompanionHomeModuleRouterProtocol,
        interactor: CompanionHomeModuleInteractorProtocol
    ) {
        self.router = router
        self.interactor = interactor
    }
}

// MARK: - CompanionHomeModulePresenterProtocol

extension CompanionHomeModulePresenter: CompanionHomeModulePresenterProtocol {
    func viewDidTapOn(item: CompanionHomeSectionItem) {
        switch item {
        case .socket:
            router.showSocketModule()
        case .settings:
            router.showSettingsModule()
        default:
            break
        }
    }
}
