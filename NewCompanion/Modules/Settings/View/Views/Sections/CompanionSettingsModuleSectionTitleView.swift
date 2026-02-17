import SwiftUI
import Themes

struct CompanionSettingsModuleSectionTitleView: View {
    
    // MARK: State
    
    @State private var text: String
    
    // MARK: Init
    
    init(text: String) {
        self.text = text
    }
    
    // MARK: Body
    
    var body: some View {
        Text(text)
            .font(.system(size: 14, weight: .medium, design: .monospaced))
            .themeTextColor(.base80)
            .textCase(nil)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
