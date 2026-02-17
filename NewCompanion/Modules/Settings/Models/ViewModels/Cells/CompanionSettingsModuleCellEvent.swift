import Foundation

enum CompanionSettingsModuleCellEvent {
    case menuChoice(kind: CompanionSettingsSectionItem, value: GemApp)
    case toggleChanged(kind: CompanionSettingsSectionItem, value: Bool)
}
