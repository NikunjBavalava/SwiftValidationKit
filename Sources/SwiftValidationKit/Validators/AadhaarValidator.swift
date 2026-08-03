import Foundation

/// Validates Indian Aadhaar numbers.
///
/// Format: 12 digits starting with 2–9. Optionally verifies the Verhoeff checksum.
public enum AadhaarValidator: Sendable {

    public static func validate(_ value: String, verifyChecksum: Bool = true) -> ValidationResult {
        let digits = value.filter(\.isNumber)

        guard !digits.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }

        let formatResult = RegexRule(RegexPatterns.aadhaar, errorKey: "aadhaar").validate(digits)
        guard formatResult.isValid else { return formatResult }

        if verifyChecksum && !VerhoeffAlgorithm.isValid(digits) {
            return .invalid(L10n("aadhaar"), errorKey: "aadhaar")
        }

        return .valid
    }
}
