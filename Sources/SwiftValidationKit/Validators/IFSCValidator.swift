import Foundation

/// Validates Indian Financial System Code (IFSC).
///
/// Format: `HDFC0001234` — four letters, zero, six alphanumeric characters.
public enum IFSCValidator: Sendable {

    public static func validate(_ value: String) -> ValidationResult {
        let cleaned = value
            .uppercased()
            .trimmingCharacters(in: .whitespacesAndNewlines)

        guard !cleaned.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }

        return RegexRule(RegexPatterns.ifsc, errorKey: "ifsc").validate(cleaned)
    }
}
