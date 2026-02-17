import SwiftUI
import Themes
import Media

struct CompanionNavigationBarView: View {
    
    // MARK: State
    
    @State private var title: String
    @State private var isBackButtonHidden: Bool
    private let backButtonAction: (() -> Void)?
    
    // MARK: Init
    
    init(
        title: String,
        isBackButtonHidden: Bool = true,
        backButtonAction: (() -> Void)? = nil
    ) {
        self.title = title
        self.backButtonAction = backButtonAction
        self.isBackButtonHidden = isBackButtonHidden
    }
    
    // MARK: Body
    
    var body: some View {
        HStack(spacing: 15) {
            if !isBackButtonHidden {
                CompanionToolbarButton(
                    icon: CompanionMedia.backArrow.image
                )
                .onSimultaneousTap {
                    backButtonAction?()
                }
            }
            Text(title)
                .font(.system(size: 24, weight: .bold, design: .monospaced))
                .themeTextColor(.base110)
        }
    }
}
