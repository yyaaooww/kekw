import SwiftUI
import Themes

struct CompanionSocketModuleMessageView: View {
    
    // MARK: State
    
    @State private var item: CompanionSocketMessage
    
    // MARK: Init
    
    init(item: CompanionSocketMessage) {
        self.item = item
    }
    
    // MARK: Body
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(item.messageTitle)
                .font(.system(size: 14, weight: .medium, design: .monospaced))
                .themeTextColor(.base110)
            Text(item.messageTime)
                .font(.system(size: 12, weight: .regular, design: .monospaced))
                .themeTextColor(.base80)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .themeBackground(.base10)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}
