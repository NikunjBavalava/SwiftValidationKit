import Foundation

/// Validates URLs supporting http, https, and ftp schemes.
public enum URLValidator: Sendable {

    public static func validate(_ value: String) -> ValidationResult {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }

        // Prefer Foundation URL parsing with scheme whitelist
        guard let url = URL(string: trimmed),
              let scheme = url.scheme?.lowercased(),
              ["http", "https", "ftp"].contains(scheme),
              url.host != nil else {
            return .invalid(L10n("url"), errorKey: "url")
        }

        return .valid
    }
}
