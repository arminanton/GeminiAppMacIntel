
import Foundation

@MainActor
final class DrivePickerServiceImpl {
    func listPlaceholderDocuments() -> [String] {
        ["Spec.md", "ReverseEngineeringNotes.pdf", "PortPlan.xlsx"]
    }
}
