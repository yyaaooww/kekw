import SwiftUI

struct CompanionSettingsModuleView<Presenter: CompanionSettingsModulePresenter>: View {
    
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
                title: "Settings",
                isBackButtonHidden: false
            ) {
                presenter.viewDidTapBackButton()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.top, 30)

            // Items
            List {
                ForEach(presenter.sections) { section in
                    CompanionSettingsModuleSectionView<Presenter>(section: section)
                }
            }
            .padding(.top, 20)
            .environment(\.defaultMinListRowHeight, 0)
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
        }
        .padding(.leading, 16)
        .padding(.trailing, 16)
        .navigationBarBackButtonHidden(true)
        .environmentObject(presenter)
        .onFirstAppear(perform: presenter.onFirstAppear)
        .themeBackground(.base)
    }
}
