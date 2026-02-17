import Foundation
import Combine

protocol CompanionSettingsModulePresenterProtocol: ObservableObject, CompanionSettingsModuleCellDelegate {
    var sections: [CompanionSettingsModuleSectionViewModel] { get }
    
    func onFirstAppear()
    func viewDidTapBackButton()
}
