import SwiftUI
import Themes

struct CompanionToolbarButton: View {
    
    // MARK: Kind
    
    enum Kind {
        case `switch`(_ selectedIcon: UIImage)
        case `default`
    }
    
    // MARK: State
    
    private let kind: Kind
    
    @State private var isSelected: Bool = false
    @State private var icon: UIImage
    @State private var selectedIcon: UIImage
    
    // MARK: Init
    
    init(icon: UIImage, kind: Kind = .default) {
        self.kind = kind
        self.icon = icon
        
        self.selectedIcon = switch kind {
        case .default: icon
        case let .switch(selectedIcon): selectedIcon
        }
    }
    
    // MARK: Body
    
    var body: some View {
        Image(uiImage: isButtonSelected() ? selectedIcon : icon)
            .resizable()
            .frame(width: 18, height: 18)
            .themeForegroundStyle(isButtonSelected() ? .brandPrimary40 : .base80)
            .padding(7)
            .themeBackground(isButtonSelected() ? .brandPrimary40Alpha(0.1) : .base10)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .onSimultaneousTap {
                isSelected = !isSelected
            }
    }
    
    // MARK: Functional
    
    private func isButtonSelected() -> Bool {
        switch kind {
        case .default: false
        case .switch: isSelected
        }
    }
}
