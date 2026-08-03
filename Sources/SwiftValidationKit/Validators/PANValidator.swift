import Foundation

/// Validates Indian Permanent Account Number (PAN).
///
/// Format: `ABCDE1234F` — five uppercase letters, four digits, one uppercase letter.
public enum PANValidator: Sendable {

    public static func validate(_ value: String) -> ValidationResult {
        let cleaned = value
            .uppercased()
            .trimmingCharacters(in: .whitespacesAndNewlines)

        guard !cleaned.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }

        return RegexRule(RegexPatterns.pan, errorKey: "pan").validate(cleaned)
    }
}
