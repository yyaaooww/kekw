import SwiftUI
import Themes
import Utilities

struct CompanionSettingsModuleSectionView<Presenter: CompanionSettingsModulePresenterProtocol>: View {
    
    // MARK: State
    
    @State var section: CompanionSettingsModuleSectionViewModel
    
    // MARK: Dependencies
    
    @EnvironmentObject var presenter: Presenter
    
    // MARK: Init
    
    init(section: CompanionSettingsModuleSectionViewModel) {
        self.section = section
    }
    
    // MARK: Body
    
    var body: some View {
        Section {
            ForEach(Array(section.items.enumerated()), id: \.element.id) { index, sectionItem in
                ZStack(alignment: .bottom) {
                    // Cell
                    CompanionSettingsModuleSectionItemFactory.makeItem(
                        by: sectionItem
                    )
                    .themeBackground(.base10)
                    .clipShape(
                        RoundedCornerShape(
                            radius: radius(at: index, in: section.items.count),
                            corners: corners(at: index, in: section.items.count)
                        )
                    )
                    // Separator
                    Rectangle()
                        .frame(height: 1)
                        .themeForegroundStyle(
                            separatorStyle(at: index, in: section.items.count)
                        )
                        .padding(.init(top: 0, leading: 12, bottom: 0, trailing: 12))
                }
                .themeListRowBackground(.base)
                .listRowSeparator(.hidden)
            }
        } header: {
            CompanionSettingsModuleSectionTitleView(
                text: section.title
            )
            .padding(.init(top: 0, leading: 15, bottom: 12, trailing: 0))
        }
        .listRowInsets(.init(top: 0, leading: 0, bottom: 0, trailing: 0))
    }
    
    // MARK: Private
    
    private func separatorStyle(
        at index: Int,
        in count: Int
    ) -> BackgroundColorStyle {
        index == count - 1 || count == 1
        ? .clear
        : .base20
    }
    
    private func radius(at index: Int, in count: Int) -> CGFloat {
        index == 0 || index == section.items.count - 1 ? 10 : 0
    }
    
    private func corners(at index: Int, in count: Int) -> UIRectCorner {
        switch (index, count){
        case (_, 1):
            .allCorners
        case (0, _):
            [.topLeft, .topRight]
        case (section.items.count - 1, _):
            [.bottomRight, .bottomLeft]
        default:
            .allCorners
        }
    }
}
