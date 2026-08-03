import Foundation

/// Validates Indian Goods and Services Tax Identification Number (GSTIN).
///
/// Format: `22AAAAA0000A1Z5` — 15 characters.
public enum GSTValidator: Sendable {

    public static func validate(_ value: String) -> ValidationResult {
        let cleaned = value
            .uppercased()
            .trimmingCharacters(in: .whitespacesAndNewlines)

        guard !cleaned.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }

        let formatResult = RegexRule(RegexPatterns.gst, errorKey: "gst").validate(cleaned)
        guard formatResult.isValid else { return formatResult }

        // First two digits are a valid state code (01–37, or 97 for Other Territory)
        guard let stateCode = Int(cleaned.prefix(2)),
              (1...37).contains(stateCode) || stateCode == 97 else {
            return .invalid(L10n("gst"), errorKey: "gst")
        }

        return .valid
    }
}
