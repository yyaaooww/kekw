import Foundation

enum Constants {
    
    // MARK: Plist
    
    enum PlistKey: String {
        case sharedAppGroupId = "SHARED_APP_GROUP_ID"
        
        static func infoFor(key: Self) -> String {
            (Bundle.main.infoDictionary?[key.rawValue] as? String)?
                .replacingOccurrences(of: "\\", with: "") ?? ""
        }
    }
}
