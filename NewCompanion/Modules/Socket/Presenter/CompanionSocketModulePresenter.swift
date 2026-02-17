import Foundation

final class CompanionSocketModulePresenter {
    
    // MARK: State
    
    @Published var items: [CompanionSocketMessage] = []
    
    // MARK: Dependencies
    
    private let router: CompanionSocketModuleRouterProtocol
    private let interactor: CompanionSocketModuleInteractorProtocol
    
    // MARK: Init
    
    init(
        router: CompanionSocketModuleRouterProtocol,
        interactor: CompanionSocketModuleInteractorProtocol
    ) {
        self.router = router
        self.interactor = interactor
    }
}

// MARK: - CompanionSocketModulePresenterProtocol

extension CompanionSocketModulePresenter: CompanionSocketModulePresenterProtocol {
    func viewDidTapBackButton() {
        router.closeSocketModule()
    }
    
    func viewDidTapOnItem(_ item: CompanionSocketMessage) {
        print(item.messageTitle)
    }
}

// MARK: - CompanionToolbarViewDelegate

extension CompanionSocketModulePresenter: CompanionToolbarViewDelegate {
    func toolbarTrashButtonDidTap() {
        //
    }
    
    func toolbarRecordButtonDidTap() {
        //
    }
    
    func toolbarFiltersButtonDidTap() {
        //
    }
}
