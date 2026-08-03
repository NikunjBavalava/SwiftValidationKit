import Foundation

/// A reusable validation rule that can be composed into a `Validator`.
public protocol ValidationRule: Sendable {
    /// Validates the given string value.
    /// - Parameter value: The input to validate.
    /// - Returns: A `ValidationResult` describing success or failure.
    func validate(_ value: String) -> ValidationResult
}
