import Foundation
import Combine

protocol CompanionSocketModulePresenterProtocol: ObservableObject {
    var items: [CompanionSocketMessage] { get }
    
    func viewDidTapBackButton()
    func viewDidTapOnItem(_ item: CompanionSocketMessage)
}
