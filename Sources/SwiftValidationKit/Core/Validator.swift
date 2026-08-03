import Foundation

/// Fluent builder for composing and running validation rules.
///
/// ```swift
/// let result = Validator()
///     .required(message: "Email is required")
///     .minLength(8, message: "Password must be at least 8 characters")
///     .validate(password)
/// ```
public struct Validator: Sendable {
    private var rules: [any ValidationRule]

    /// Creates an empty validator ready for rule chaining.
    public init() {
        self.rules = []
    }

    /// Creates a validator with a pre-built set of rules.
    public init(rules: [any ValidationRule]) {
        self.rules = rules
    }

    // MARK: - Fluent Rule Builders

    /// Adds a custom rule.
    @discardableResult
    public func addRule(_ rule: any ValidationRule) -> Validator {
        var copy = self
        copy.rules.append(rule)
        return copy
    }

    /// Requires a non-empty value.
    @discardableResult
    public func required(message: String? = nil) -> Validator {
        addRule(RequiredRule(message: message))
    }

    /// Requires a minimum length.
    @discardableResult
    public func minLength(_ length: Int, message: String? = nil) -> Validator {
        addRule(MinLengthRule(length, message: message))
    }

    /// Requires a maximum length.
    @discardableResult
    public func maxLength(_ length: Int, message: String? = nil) -> Validator {
        addRule(MaxLengthRule(length, message: message))
    }

    /// Requires an exact length.
    @discardableResult
    public func exactLength(_ length: Int, message: String? = nil) -> Validator {
        addRule(ExactLengthRule(length, message: message))
    }

    /// Requires at least one uppercase letter.
    @discardableResult
    public func containsUppercase(message: String? = nil) -> Validator {
        addRule(ContainsUppercaseRule(message: message))
    }

    /// Requires at least one lowercase letter.
    @discardableResult
    public func containsLowercase(message: String? = nil) -> Validator {
        addRule(ContainsLowercaseRule(message: message))
    }

    /// Requires at least one digit.
    @discardableResult
    public func containsNumber(message: String? = nil) -> Validator {
        addRule(ContainsNumberRule(message: message))
    }

    /// Requires at least one special character.
    @discardableResult
    public func containsSpecialCharacter(message: String? = nil) -> Validator {
        addRule(ContainsSpecialCharacterRule(message: message))
    }

    /// Validates against a regular expression.
    @discardableResult
    public func regex(_ pattern: String, errorKey: String = "regex", message: String? = nil) -> Validator {
        addRule(RegexRule(pattern, errorKey: errorKey, message: message))
    }

    // MARK: - Execute

    /// Runs all rules in order and returns the first failure, or `.valid`.
    public func validate(_ value: String) -> ValidationResult {
        for rule in rules {
            let result = rule.validate(value)
            if !result.isValid {
                return result
            }
        }
        return .valid
    }

    /// Runs all rules and collects every failure.
    public func validateAll(_ value: String) -> [ValidationResult] {
        rules.map { $0.validate(value) }.filter { !$0.isValid }
    }
}

// MARK: - Convenience Static Validators

extension Validator {

    /// Applies an optional custom message when validation fails.
    private static func withMessage(_ result: ValidationResult, message: String?) -> ValidationResult {
        guard !result.isValid, let message else { return result }
        return .invalid(message, errorKey: result.errorKey)
    }

    /// Validates an email address.
    public static func email(_ value: String, message: String? = nil) -> ValidationResult {
        withMessage(EmailValidator.validate(value), message: message)
    }

    /// Validates a password with default strength rules.
    public static func password(_ value: String, message: String? = nil) -> ValidationResult {
        withMessage(PasswordValidator.validate(value), message: message)
    }

    /// Validates a phone number for the given country (default: India).
    public static func phone(_ value: String, country: PhoneCountry = .india, message: String? = nil) -> ValidationResult {
        withMessage(PhoneValidator.validate(value, country: country), message: message)
    }

    /// Validates a URL (http, https, ftp).
    public static func url(_ value: String, message: String? = nil) -> ValidationResult {
        withMessage(URLValidator.validate(value), message: message)
    }

    /// Validates a username.
    public static func username(_ value: String, message: String? = nil) -> ValidationResult {
        withMessage(UsernameValidator.validate(value), message: message)
    }

    /// Validates a person's name.
    public static func name(_ value: String, message: String? = nil) -> ValidationResult {
        withMessage(NameValidator.validate(value), message: message)
    }

    /// Validates an age within an optional range.
    public static func age(_ value: String, min: Int = 1, max: Int = 150, message: String? = nil) -> ValidationResult {
        withMessage(AgeValidator.validate(value, min: min, max: max), message: message)
    }

    /// Validates a date string against a format.
    public static func date(_ value: String, format: String = "yyyy-MM-dd", message: String? = nil) -> ValidationResult {
        withMessage(DateValidator.validate(value, format: format), message: message)
    }

    /// Validates a one-time password (OTP).
    public static func otp(_ value: String, length: Int? = nil, message: String? = nil) -> ValidationResult {
        withMessage(OTPValidator.validate(value, length: length), message: message)
    }

    /// Validates a credit card number (Luhn + optional brand detection).
    public static func creditCard(_ value: String, message: String? = nil) -> ValidationResult {
        withMessage(CreditCardValidator.validate(value), message: message)
    }

    /// Validates a CVV.
    public static func cvv(_ value: String, cardType: CreditCardType? = nil, message: String? = nil) -> ValidationResult {
        withMessage(CVVValidator.validate(value, cardType: cardType), message: message)
    }

    /// Validates a card expiry date (MM/YY or MM/YYYY).
    public static func expiryDate(_ value: String, message: String? = nil) -> ValidationResult {
        withMessage(ExpiryDateValidator.validate(value), message: message)
    }

    /// Validates an IBAN.
    public static func iban(_ value: String, message: String? = nil) -> ValidationResult {
        withMessage(IBANValidator.validate(value), message: message)
    }

    /// Validates an Indian PAN card number.
    public static func pan(_ value: String, message: String? = nil) -> ValidationResult {
        withMessage(PANValidator.validate(value), message: message)
    }

    /// Validates an Indian Aadhaar number (with optional Verhoeff checksum).
    public static func aadhaar(_ value: String, verifyChecksum: Bool = true, message: String? = nil) -> ValidationResult {
        withMessage(AadhaarValidator.validate(value, verifyChecksum: verifyChecksum), message: message)
    }

    /// Validates an Indian GST number.
    public static func gst(_ value: String, message: String? = nil) -> ValidationResult {
        withMessage(GSTValidator.validate(value), message: message)
    }

    /// Validates an Indian IFSC code.
    public static func ifsc(_ value: String, message: String? = nil) -> ValidationResult {
        withMessage(IFSCValidator.validate(value), message: message)
    }

    /// Validates an Indian PIN code.
    public static func pinCode(_ value: String, message: String? = nil) -> ValidationResult {
        withMessage(PINCodeValidator.validate(value), message: message)
    }

    /// Validates an Indian vehicle registration number.
    public static func vehicleNumber(_ value: String, message: String? = nil) -> ValidationResult {
        withMessage(VehicleNumberValidator.validate(value), message: message)
    }

    /// Validates a passport number.
    public static func passport(_ value: String, message: String? = nil) -> ValidationResult {
        withMessage(PassportValidator.validate(value), message: message)
    }
}
