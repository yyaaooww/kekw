import SwiftUI
import Themes
import Media

// MARK: - CompanionToolbarView

struct CompanionToolbarView: View {
    
    // MARK: Dependencies
   
    private weak var delegate: CompanionToolbarViewDelegate?
    
    // MARK: Init
    
    init(delegate: CompanionToolbarViewDelegate) {
        self.delegate = delegate
    }
    
    // MARK: Body
    
    var body: some View {
        HStack(spacing: 10) {
            // Recording
            CompanionToolbarButton(
                icon: CompanionMedia.toolbarPlay.image,
                kind: .switch(CompanionMedia.toolbarStop.image)
            )
            .onSimultaneousTap {
                delegate?.toolbarRecordButtonDidTap()
            }
            
            Spacer()
            
            // Filters
            CompanionToolbarButton(
                icon: CompanionMedia.toolbarFilters.image,
                kind: .switch(CompanionMedia.toolbarFilters.image)
            )
            .onSimultaneousTap {
                delegate?.toolbarFiltersButtonDidTap()
            }
            
            // Trash
            CompanionToolbarButton(
                icon: CompanionMedia.toolbarTrash.image
            )
            .onSimultaneousTap {
                delegate?.toolbarTrashButtonDidTap()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: 32)
    }
}
