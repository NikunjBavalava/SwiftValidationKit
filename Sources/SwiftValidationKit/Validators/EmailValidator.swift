import Foundation

/// Validates email addresses with RFC-inspired rules.
public enum EmailValidator: Sendable {

    /// Validates an email address.
    ///
    /// Rejects incomplete addresses (`abc@`, `@gmail.com`), bare strings,
    /// and consecutive dots in the local part.
    public static func validate(_ value: String) -> ValidationResult {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmed.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }

        // Must contain exactly one @ with non-empty local and domain parts
        let parts = trimmed.split(separator: "@", omittingEmptySubsequences: false)
        guard parts.count == 2,
              !parts[0].isEmpty,
              !parts[1].isEmpty else {
            return .invalid(L10n("email"), errorKey: "email")
        }

        let local = String(parts[0])
        let domain = String(parts[1])

        // Reject consecutive dots
        if local.contains("..") || domain.contains("..") {
            return .invalid(L10n("email"), errorKey: "email")
        }

        // Domain must contain a dot and a TLD of at least 2 characters
        guard domain.contains("."),
              let tld = domain.split(separator: ".").last,
              tld.count >= 2 else {
            return .invalid(L10n("email"), errorKey: "email")
        }

        // Local part must not start or end with a dot
        if local.hasPrefix(".") || local.hasSuffix(".") {
            return .invalid(L10n("email"), errorKey: "email")
        }

        return RegexRule(RegexPatterns.email, errorKey: "email").validate(trimmed)
    }
}
