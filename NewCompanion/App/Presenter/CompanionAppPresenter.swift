import Foundation
import Swinject
import ReactiveSwift

final class CompanionAppPresenter: ObservableObject {
    
    // MARK: Dependencies
    
    let container: Container
    private let interactor: CompanionAppInteractorProtocol
    
    // MARK: Published
    
    @Published var flow: CompanionAppCoordinatorRoutes = .app
    
    // MARK: Init
    
    init(
        interactor: CompanionAppInteractorProtocol,
        container: Container
    ) {
        self.interactor = interactor
        self.container = container
    }
    
    // MARK: Lifecycle
    
    func onFirstAppear() {
        loadLocalStorage()
    }
    
    // MARK: Private
    
    private func loadLocalStorage() {
        interactor
            .loadLocalStorageProducer()
            .flatMapError { [interactor] _ -> SignalProducer<Void, Error> in
                interactor.reloadLocalStorageProducer()
            }
            .take(duringLifetimeOf: self)
            .observe(on: UIScheduler())
            .startWithResult { [weak self] result in
                switch result {
                case .success:
                    self?.loadAppSettings()
                    self?.setupObservers()
                case let .failure(error):
                    fatalError("Local storage can't be load \(error)")
                }
            }
    }
    
    private func setupObservers() {
        interactor
            .isDarkModeEnabledChangesProducer
            .take(duringLifetimeOf: self)
            .observe(on: UIScheduler())
            .startWithResult { [weak self] result in
                guard let self else { return }
                switch result {
                case let .success(isDarkModeEnabled):
                    guard let isDarkModeEnabled else { return }
                    interactor.setThemeOption(isDarkModeEnabled ? .dark : .light)
                case .failure:
                    break
                }
            }
    }
    
    private func loadAppSettings() {
        interactor
            .appSettingsProducer
            .take(duringLifetimeOf: self)
            .observe(on: UIScheduler())
            .startWithResult { [weak self] result in
                guard let self else { return }
                switch result {
                case let .success(appSettings):
                    if appSettings == nil {
                        interactor
                            .saveProducer(appSettings: .default)
                            .take(duringLifetimeOf: self)
                            .start()
                    }
                case .failure(_):
                    break
                }
            }
    }
}
