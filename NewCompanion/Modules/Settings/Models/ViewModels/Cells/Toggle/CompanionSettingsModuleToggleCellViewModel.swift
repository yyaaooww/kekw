import Foundation
import Combine
import SwiftUI

final class CompanionSettingsModuleToggleCellViewModel: Identifiable, ObservableObject {
    
    // MARK: ID
    
    var id: String
    
    // MARK: Dependencies
    
    weak var delegate: CompanionSettingsModuleCellDelegate?
    
    // MARK: State
    
    @Published var isOn: Bool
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
        isOn: Bool,
        delegate: CompanionSettingsModuleCellDelegate?
    ) {
        self.id = id
        self.kind = kind
        self.title = title
        self.icon = icon
        self.isOn = isOn
        self.delegate = delegate
        
        setupBindings()
    }
    
    private func setupBindings() {
        $isOn
            .dropFirst()
            .sink { [weak self] value in
                guard let self = self else { return }
                delegate?.handleEvent(.toggleChanged(kind: kind, value: value))
            }
            .store(in: &cancellables)
    }
}
