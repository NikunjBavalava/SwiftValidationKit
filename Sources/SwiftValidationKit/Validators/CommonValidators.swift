import Foundation

/// Validates usernames (alphanumeric, underscore, hyphen; 3–30 chars).
public enum UsernameValidator: Sendable {

    public static func validate(_ value: String) -> ValidationResult {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }
        return RegexRule(RegexPatterns.username, errorKey: "username").validate(trimmed)
    }
}

/// A reusable username rule for the fluent builder.
public struct UsernameRule: ValidationRule {
    public init() {}

    public func validate(_ value: String) -> ValidationResult {
        UsernameValidator.validate(value)
    }
}

/// Validates person names (Unicode letters, spaces, hyphens, apostrophes).
public enum NameValidator: Sendable {

    public static func validate(_ value: String) -> ValidationResult {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }
        guard trimmed.count <= 80 else {
            return .invalid(L10n("max_length", "80"), errorKey: "max_length")
        }

        // Allow Unicode letters plus spaces, hyphens, and apostrophes.
        let allowed = CharacterSet.letters
            .union(.whitespaces)
            .union(CharacterSet(charactersIn: "'-"))

        guard trimmed.unicodeScalars.allSatisfy({ allowed.contains($0) }) else {
            return .invalid(L10n("name"), errorKey: "name")
        }

        // Must contain at least one letter
        guard trimmed.rangeOfCharacter(from: .letters) != nil else {
            return .invalid(L10n("name"), errorKey: "name")
        }

        return .valid
    }
}

/// Validates age as an integer within a configurable range.
public enum AgeValidator: Sendable {

    public static func validate(_ value: String, min: Int = 1, max: Int = 150) -> ValidationResult {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }
        guard let age = Int(trimmed) else {
            return .invalid(L10n("age"), errorKey: "age")
        }
        guard age >= min, age <= max else {
            return .invalid(L10n("age_range", "\(min)", "\(max)"), errorKey: "age_range")
        }
        return .valid
    }
}

/// Validates date strings against a format.
public enum DateValidator: Sendable {

    public static func validate(_ value: String, format: String = "yyyy-MM-dd") -> ValidationResult {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }

        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        formatter.dateFormat = format
        formatter.isLenient = false

        guard formatter.date(from: trimmed) != nil else {
            return .invalid(L10n("date_format", format), errorKey: "date")
        }
        return .valid
    }
}

/// Validates one-time passwords (OTPs).
public enum OTPValidator: Sendable {

    public static func validate(_ value: String, length: Int? = nil) -> ValidationResult {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }

        if let length {
            guard trimmed.count == length, trimmed.allSatisfy(\.isNumber) else {
                return .invalid(L10n("otp"), errorKey: "otp")
            }
            return .valid
        }

        return RegexRule(RegexPatterns.otp, errorKey: "otp").validate(trimmed)
    }
}
