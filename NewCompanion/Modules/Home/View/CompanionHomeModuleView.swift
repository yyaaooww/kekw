import SwiftUI
import Themes

struct CompanionHomeModuleView<Presenter: CompanionHomeModulePresenterProtocol>: View {
    
    // MARK: Environment
    
    @Environment(\.theme) private var theme
    
    // MARK: Dependencies
    
    @StateObject private var presenter: Presenter
    
    // MARK: State
    
    private let sections = [
        CompanionHomeSection(
            title: "Network",
            items: [.socket, .http, .pushNotifications]
        ),
        CompanionHomeSection(
            title: "Storages",
            items: [.keychain, .userDefaults, .application]
        ),
        CompanionHomeSection(
            title: "Other",
            items: [.settings]
        ),
    ]
    
    // MARK: Init
    
    init(presenter: @autoclosure @escaping () -> Presenter) {
        _presenter = .init(wrappedValue: presenter())
    }
    
    // MARK: Body
    
    public var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            CompanionNavigationBarView(
                title: "Companion",
                isBackButtonHidden: true
            )
            .padding(EdgeInsets(top: 30, leading: 16, bottom: 10, trailing: 20))
            
            List {
                ForEach(sections) { section in
                    CompanionHomeModuleSectionView<Presenter>(section)
                }
            }
            .environment(\.defaultMinListRowHeight, 0)
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
        }
        .themeBackground(.base)
        .environmentObject(presenter)
    }
}
