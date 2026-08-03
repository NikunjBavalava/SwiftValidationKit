import Foundation

// MARK: - Required

/// Fails when the value is empty or whitespace-only.
public struct RequiredRule: ValidationRule {
    public let message: String?

    public init(message: String? = nil) {
        self.message = message
    }

    public func validate(_ value: String) -> ValidationResult {
        if value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return .invalid(message ?? L10n("required"), errorKey: "required")
        }
        return .valid
    }
}

// MARK: - Length

/// Enforces a minimum character count.
public struct MinLengthRule: ValidationRule {
    public let length: Int
    public let message: String?

    public init(_ length: Int, message: String? = nil) {
        self.length = length
        self.message = message
    }

    public func validate(_ value: String) -> ValidationResult {
        if value.count < length {
            return .invalid(message ?? L10n("min_length", "\(length)"), errorKey: "min_length")
        }
        return .valid
    }
}

/// Enforces a maximum character count.
public struct MaxLengthRule: ValidationRule {
    public let length: Int
    public let message: String?

    public init(_ length: Int, message: String? = nil) {
        self.length = length
        self.message = message
    }

    public func validate(_ value: String) -> ValidationResult {
        if value.count > length {
            return .invalid(message ?? L10n("max_length", "\(length)"), errorKey: "max_length")
        }
        return .valid
    }
}

/// Enforces an exact character count.
public struct ExactLengthRule: ValidationRule {
    public let length: Int
    public let message: String?

    public init(_ length: Int, message: String? = nil) {
        self.length = length
        self.message = message
    }

    public func validate(_ value: String) -> ValidationResult {
        if value.count != length {
            return .invalid(message ?? L10n("exact_length", "\(length)"), errorKey: "exact_length")
        }
        return .valid
    }
}

/// Convenience alias matching the project structure name.
public typealias LengthRule = MinLengthRule

// MARK: - Regex

/// Validates against a regular expression pattern.
public struct RegexRule: ValidationRule {
    public let pattern: String
    public let errorKey: String
    public let message: String?

    public init(_ pattern: String, errorKey: String = "regex", message: String? = nil) {
        self.pattern = pattern
        self.errorKey = errorKey
        self.message = message
    }

    public func validate(_ value: String) -> ValidationResult {
        guard let regex = try? NSRegularExpression(pattern: pattern) else {
            return .invalid(message ?? L10n(errorKey), errorKey: errorKey)
        }
        let range = NSRange(value.startIndex..., in: value)
        let match = regex.firstMatch(in: value, options: [], range: range)
        if match == nil || match?.range.length != value.utf16.count {
            return .invalid(message ?? L10n(errorKey), errorKey: errorKey)
        }
        return .valid
    }
}

// MARK: - Character Composition

/// Requires at least one uppercase letter.
public struct ContainsUppercaseRule: ValidationRule {
    public let message: String?

    public init(message: String? = nil) {
        self.message = message
    }

    public func validate(_ value: String) -> ValidationResult {
        if value.rangeOfCharacter(from: .uppercaseLetters) == nil {
            return .invalid(message ?? L10n("contains_uppercase"), errorKey: "contains_uppercase")
        }
        return .valid
    }
}

/// Requires at least one lowercase letter.
public struct ContainsLowercaseRule: ValidationRule {
    public let message: String?

    public init(message: String? = nil) {
        self.message = message
    }

    public func validate(_ value: String) -> ValidationResult {
        if value.rangeOfCharacter(from: .lowercaseLetters) == nil {
            return .invalid(message ?? L10n("contains_lowercase"), errorKey: "contains_lowercase")
        }
        return .valid
    }
}

/// Requires at least one decimal digit.
public struct ContainsNumberRule: ValidationRule {
    public let message: String?

    public init(message: String? = nil) {
        self.message = message
    }

    public func validate(_ value: String) -> ValidationResult {
        if value.rangeOfCharacter(from: .decimalDigits) == nil {
            return .invalid(message ?? L10n("contains_number"), errorKey: "contains_number")
        }
        return .valid
    }
}

/// Requires at least one special (non-alphanumeric) character.
public struct ContainsSpecialCharacterRule: ValidationRule {
    public let message: String?

    public init(message: String? = nil) {
        self.message = message
    }

    public func validate(_ value: String) -> ValidationResult {
        let allowed = CharacterSet.alphanumerics.inverted
        if value.rangeOfCharacter(from: allowed) == nil {
            return .invalid(message ?? L10n("contains_special"), errorKey: "contains_special")
        }
        return .valid
    }
}
