import Foundation

/// Validates Indian PIN (postal) codes.
///
/// Format: 6 digits, first digit 1–9 (e.g. `380015`).
public enum PINCodeValidator: Sendable {

    public static func validate(_ value: String) -> ValidationResult {
        let digits = value.filter(\.isNumber)

        guard !digits.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }

        return RegexRule(RegexPatterns.pinCode, errorKey: "pin_code").validate(digits)
    }
}

/// Validates Indian vehicle registration numbers.
///
/// Common format: `GJ01AB1234` (state + RTO + series + number).
public enum VehicleNumberValidator: Sendable {

    public static func validate(_ value: String) -> ValidationResult {
        let cleaned = value
            .uppercased()
            .filter { !$0.isWhitespace && $0 != "-" }

        guard !cleaned.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }

        return RegexRule(RegexPatterns.vehicleNumber, errorKey: "vehicle").validate(cleaned)
    }
}

/// Validates passport numbers (India-style and generic alphanumeric).
public enum PassportValidator: Sendable {

    public static func validate(_ value: String) -> ValidationResult {
        let cleaned = value
            .uppercased()
            .trimmingCharacters(in: .whitespacesAndNewlines)

        guard !cleaned.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }

        return RegexRule(RegexPatterns.passport, errorKey: "passport").validate(cleaned)
    }
}
