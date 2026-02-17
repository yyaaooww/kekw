import Foundation
import SwiftUI

final class CompanionSettingsModuleSectionViewModel: Identifiable {
    
    // MARK: State
    
    let id: String
    let title: String
    let items: [CompanionSettingsModuleCellViewModel]
    
    // MARK: Init
    
    init(
        id: String,
        title: String,
        items: [CompanionSettingsModuleCellViewModel]
    ) {
        self.id = id
        self.title = title
        self.items = items
    }
}
