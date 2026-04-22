import Foundation

final class SyntaxHighlighter {
    func highlight(_ source: String) -> AttributedString {
        AttributedString(source)
    }

    func languageHint(from source: String) -> String {
        let trimmed = source.trimmed.lowercased()
        if trimmed.contains("import swiftui") || trimmed.contains("let body") {
            return "swift"
        }
        if trimmed.contains("def ") || trimmed.contains("import pathlib") {
            return "python"
        }
        return "plain"
    }
}
