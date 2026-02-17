import Foundation

struct CompanionHomeSection: Identifiable {
    var id: String { title }
    
    let title: String
    let items: [CompanionHomeSectionItem]
}
