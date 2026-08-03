import Foundation

/// The outcome of a validation check.
public struct ValidationResult: Equatable, Sendable {
    /// Whether the input passed validation.
    public let isValid: Bool

    /// Human-readable failure message. `nil` when valid.
    public let message: String?

    /// Machine-readable error key used for localization lookup.
    public let errorKey: String?

    /// Creates a validation result.
    public init(isValid: Bool, message: String? = nil, errorKey: String? = nil) {
        self.isValid = isValid
        self.message = message
        self.errorKey = errorKey
    }

    /// A successful validation result.
    public static let valid = ValidationResult(isValid: true)

    /// Creates a failed validation result with a message and optional error key.
    public static func invalid(_ message: String, errorKey: String? = nil) -> ValidationResult {
        ValidationResult(isValid: false, message: message, errorKey: errorKey)
    }
}

extension ValidationResult: CustomStringConvertible {
    public var description: String {
        if isValid {
            return "ValidationResult(valid)"
        }
        return "ValidationResult(invalid: \(message ?? "unknown"))"
    }
}
