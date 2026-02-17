import Foundation
import Combine
import SwiftUI

final class CompanionSettingsModuleMenuCellViewModel: Identifiable, ObservableObject {
    
    // MARK: ID
    
    var id: String
    
    // MARK: Dependencies
    
    weak var delegate: CompanionSettingsModuleCellDelegate?
    
    // MARK: State
    
    @Published var selectedOption: GemApp
    var options = GemApp.allCases
    
    let title: String?
    let icon: UIImage?
    let kind: CompanionSettingsSectionItem
    
    // MARK: Cancellabales
    
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: Init
    
    init(
        id: String,
        kind: CompanionSettingsSectionItem,
        title: String?,
        icon: UIImage?,
        selectedOption: GemApp,
        delegate: CompanionSettingsModuleCellDelegate?
    ) {
        self.id = id
        self.kind = kind
        self.title = title
        self.icon = icon
        self.selectedOption = selectedOption
        self.delegate = delegate
        
        setupBindings()
    }
    
    private func setupBindings() {
        $selectedOption
            .dropFirst()
            .sink { [weak self] value in
                guard let self = self else { return }
                delegate?.handleEvent(.menuChoice(kind: kind, value: value))
            }
            .store(in: &cancellables)
    }
}
