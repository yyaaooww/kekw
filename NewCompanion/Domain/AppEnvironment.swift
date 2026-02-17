import Foundation

enum GemApp: String, CaseIterable {
    case coWork
    case gemTeam
    case gemSpace
    
    var title: String {
        switch self {
        case .coWork: "CoWork"
        case .gemTeam: "GemTeam"
        case .gemSpace: "GemSpace"
        }
    }
    
    var code: String {
        switch self {
        case .coWork: "coWork"
        case .gemTeam: "gem.team"
        case .gemSpace: "gnetwork" // or gemspace
        }
    }
}

enum GemAppEnvironment: String {
    case prod = "production"
    case stage = "stage"
    case preprod = "preprod"
}

struct GemAppInfo {
    
    // MARK: Properties
    
    let app: GemApp
    let environment: GemAppEnvironment
    
    // MARK: Computed properties
    
    var title: String {
        environment.rawValue
    }
    
    var prefix: String {
        switch app {
        case .coWork: "3676DB9MBD"
        case .gemTeam: "YG9XQ427MV"
        case .gemSpace: "85NN9U237X"
        }
    }
    
    var domain: String {
        switch app {
        case .coWork: "ru"
        case .gemTeam: "com"
        case .gemSpace: "com"
        }
    }
    
    var keychainGroup: String {
        switch environment {
        case .prod:
            "\(prefix).group.\(domain).\(app.code).keychain"
        case .stage, .preprod:
            "\(prefix).group.\(domain).\(app.code).\(environment).keychain"
        }
    }
    
    var appGroup: String {
        switch environment {
        case .prod:
            "group.\(domain).\(app.code).sharedData"
        case .stage, .preprod:
            "group.\(domain).\(app.code).\(environment).sharedData"
        }
    }
   
    // MARK: Init
    
    init(app: GemApp, environment: GemAppEnvironment = .stage) {
        self.app = app
        self.environment = environment
    }
    
    // MARK: Static
    
    public static let `default` = GemAppInfo(
        app: .coWork,
        environment: .stage
    )
}
