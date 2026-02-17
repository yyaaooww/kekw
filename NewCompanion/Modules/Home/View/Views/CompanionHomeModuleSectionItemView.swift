import SwiftUI
import Themes
import Media

struct CompanionHomeModuleSectionItemView: View {
    
    // MARK: Properties
    
    private let text: String
    private let image: UIImage
    
    // MARK: Init
    
    init(text: String, image: UIImage) {
        self.text = text
        self.image = image
    }
    
    // MARK: Body
    
    var body: some View {
        HStack(alignment: .center, spacing: 10) {
            Image(uiImage: image)
                .resizable()
                .frame(width: 18, height: 18)
                .themeForegroundStyle(.brandPrimary40)
                .padding(7)
                .themeBackground(.brandPrimary40Alpha(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            Text(text)
                .font(.system(size: 16, weight: .medium, design: .monospaced))
                .themeTextColor(.base110)
            Spacer()
            Image(uiImage: CompanionMedia.homeArrow.image)
                .resizable()
                .frame(width: 24, height: 24)
                .themeForegroundStyle(.base80)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .contentShape(Rectangle())
        .themeBackground(.base)
    }
}
