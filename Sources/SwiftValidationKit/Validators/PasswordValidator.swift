import Foundation

/// Validates passwords against configurable strength rules.
public enum PasswordValidator: Sendable {

    /// Default rules: required, min 8, uppercase, lowercase, number, special.
    public static func validate(_ value: String) -> ValidationResult {
        Validator()
            .required()
            .minLength(8)
            .containsUppercase()
            .containsLowercase()
            .containsNumber()
            .containsSpecialCharacter()
            .validate(value)
    }

    /// Returns a detailed password strength analysis.
    public static func strength(_ value: String) -> PasswordStrength {
        PasswordStrength.evaluate(value)
    }
}
