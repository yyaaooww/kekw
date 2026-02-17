import SwiftUI

struct CompanionHomeModuleSectionView<Presenter: CompanionHomeModulePresenterProtocol>: View {
    
    // MARK: State
    
    @State private var section: CompanionHomeSection
    
    // MARK: Dependencies
    
    @EnvironmentObject var presenter: Presenter
    
    // MARK: Init
    
    init(_ section: CompanionHomeSection) {
        self.section = section
    }
    
    // MARK: Body
    
    var body: some View {
        Section {
            ForEach(section.items) { sectionItem in
                CompanionHomeModuleSectionItemView(
                    text: sectionItem.title,
                    image: sectionItem.icon
                )
                .padding(EdgeInsets(top: 10, leading: 0, bottom: 10, trailing: 0))
                .onTapGesture {
                    presenter.viewDidTapOn(item: sectionItem)
                }
            }
        } header: {
            CompanionHomeModuleSectionTitleView(
                text: section.title
            )
            .padding(.leading, 0)
        }
        .listRowSeparator(.hidden)
        .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16))
        .themeListRowBackground(.base)
    }
}
