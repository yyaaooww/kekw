import Foundation
import Media
import ReactiveSwift

final class CompanionSettingsModulePresenter {
    
    // MARK: State
    
    @Published var sections: [CompanionSettingsModuleSectionViewModel] = []
    
    // MARK: ViewModels
    
    private var darkModeViewModel: CompanionSettingsModuleToggleCellViewModel?
    private var currentAppViewModel: CompanionSettingsModuleMenuCellViewModel?
    
    // MARK: Dependencies
    
    private let router: CompanionSettingsModuleRouterProtocol
    private let interactor: CompanionSettingsModuleInteractorProtocol
    private let dataSource: CompanionSettingsModuleDataSourceProtocol
    
    // MARK: Init
    
    init(
        router: CompanionSettingsModuleRouterProtocol,
        interactor: CompanionSettingsModuleInteractorProtocol,
        dataSource: CompanionSettingsModuleDataSourceProtocol
    ) {
        self.router = router
        self.interactor = interactor
        self.dataSource = dataSource
    }
    
    // MARK: Private
    
    private func setupViewModels(with sections: [CompanionSettingsModuleSectionViewModel]) {
        sections.forEach { section in
            section.items.forEach { cell in
                switch (cell.settingsKind, cell.viewModelKind) {
                case let (.darkMode, .toggle(viewModel)):
                    darkModeViewModel = viewModel
                case let (.app, .menu(viewModel)):
                    currentAppViewModel = viewModel
                default:
                    break
                }
            }
        }
    }
}

// MARK: - CompanionSettingsModulePresenterProtocol

extension CompanionSettingsModulePresenter: CompanionSettingsModulePresenterProtocol {
    func onFirstAppear() {
        interactor
            .appSettingsProducer()
            .take(duringLifetimeOf: self)
            .observe(on: UIScheduler())
            .startWithResult { [weak self] result in
                guard let self else { return }
                switch result {
                case let .success(appSettings):
                    sections = dataSource.sections(for: appSettings)
                    setupViewModels(with: sections)
                case .failure:
                    break
                }
            }
    }
    
    func viewDidTapBackButton() {
        router.closeSettingsModule()
    }
}

// MARK: - CompanionSettingsModuleCellDelegate

extension CompanionSettingsModulePresenter: CompanionSettingsModuleCellDelegate {
    func handleEvent(_ event: CompanionSettingsModuleCellEvent) {
        switch event {
        case let .toggleChanged(kind, value):
            if kind == .darkMode {
                interactor
                    .saveProducer(isDarkModeEnabled: value)
                    .take(duringLifetimeOf: self)
                    .start()
            }
        case let .menuChoice(kind, value):
            if kind == .app {
                interactor
                    .saveProducer(currentApp: value)
                    .take(duringLifetimeOf: self)
                    .start()
            }
        }
    }
}
