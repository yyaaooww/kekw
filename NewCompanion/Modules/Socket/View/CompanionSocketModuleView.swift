import SwiftUI
import Utilities

struct CompanionSocketModuleView<Presenter: CompanionSocketModulePresenter>: View {
    
    // MARK: Dependencies
    
    @StateObject private var presenter: Presenter
    
    // MARK: Init
    
    init(presenter: @autoclosure @escaping () -> Presenter) {
        _presenter = .init(wrappedValue: presenter())
    }
    
    // MARK: Body
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Navigation bar
            CompanionNavigationBarView(
                title: "Socket",
                isBackButtonHidden: false
            ) {
                presenter.viewDidTapBackButton()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.top, 30)
            
            // Toolbar
            CompanionToolbarView(
                delegate: presenter
            )
            .padding(.top, 20)
            
            // Items
            List {
                ForEach(presenter.items, id: \.id) { item in
                    CompanionSocketModuleMessageView(
                        item: item
                    )
                    .listRowSeparator(.hidden)
                    .themeListRowBackground(.base)
                    .listRowInsets(.init(top: 0, leading: 0, bottom: 10, trailing: 0))
                    .onSimultaneousTap {
                        presenter.viewDidTapOnItem(item)
                    }
                }
            }
            .padding(.top, 20)
            .environment(\.defaultMinListRowHeight, 0)
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
        }
        .padding(.leading, 16)
        .padding(.trailing, 16)
        .themeBackground(.base)
        .navigationBarBackButtonHidden(true)
        .environmentObject(presenter)
    }
}
