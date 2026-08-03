import Foundation

/// Supported countries for phone number validation.
public enum PhoneCountry: String, Sendable, CaseIterable {
    case india = "IN"
    case us = "US"
    case uk = "GB"

    /// Country calling code without the `+`.
    public var callingCode: String {
        switch self {
        case .india: return "91"
        case .us: return "1"
        case .uk: return "44"
        }
    }

    /// Expected national number length (digits only, without country code).
    public var nationalLength: ClosedRange<Int> {
        switch self {
        case .india: return 10...10
        case .us: return 10...10
        case .uk: return 10...11
        }
    }

    /// Pattern for the national number (without country code).
    public var nationalPattern: String {
        switch self {
        case .india: return #"^[6-9][0-9]{9}$"#
        case .us: return #"^[2-9][0-9]{9}$"#
        case .uk: return #"^[1-9][0-9]{9,10}$"#
        }
    }
}

/// Validates phone numbers for India, US, and UK.
public enum PhoneValidator: Sendable {

    /// Validates a phone number for the specified country.
    ///
    /// Accepts formats with or without country code, spaces, dashes, and parentheses.
    public static func validate(_ value: String, country: PhoneCountry = .india) -> ValidationResult {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }

        let digits = trimmed.filter(\.isNumber)

        // Strip leading country code if present
        var national = digits
        if digits.hasPrefix(country.callingCode),
           digits.count > country.nationalLength.upperBound {
            national = String(digits.dropFirst(country.callingCode.count))
        }

        // Also handle leading 0 for India/UK
        if (country == .india || country == .uk), national.hasPrefix("0") {
            national = String(national.dropFirst())
        }

        guard country.nationalLength.contains(national.count) else {
            return .invalid(L10n("phone"), errorKey: "phone")
        }

        return RegexRule(country.nationalPattern, errorKey: "phone").validate(national)
    }
}
