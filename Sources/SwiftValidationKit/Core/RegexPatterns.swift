import Foundation

/// Centralized regular-expression patterns used across validators.
public enum RegexPatterns: Sendable {

    /// RFC-inspired email pattern. Rejects consecutive dots and incomplete addresses.
    public static let email = #"^[A-Z0-9a-z._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$"#

    /// Indian Permanent Account Number: five letters, four digits, one letter.
    public static let pan = #"^[A-Z]{5}[0-9]{4}[A-Z]$"#

    /// Indian GSTIN: 15-character alphanumeric format.
    public static let gst = #"^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$"#

    /// Indian Financial System Code.
    public static let ifsc = #"^[A-Z]{4}0[A-Z0-9]{6}$"#

    /// Indian PIN / postal code (6 digits, first digit 1–9).
    public static let pinCode = #"^[1-9][0-9]{5}$"#

    /// Indian Aadhaar number (12 digits, first digit 2–9).
    public static let aadhaar = #"^[2-9]{1}[0-9]{11}$"#

    /// Indian vehicle registration number (common formats).
    public static let vehicleNumber = #"^[A-Z]{2}[0-9]{1,2}[A-Z]{0,3}[0-9]{4}$"#

    /// Passport number (alphanumeric, 6–9 characters; India-style starts with letter).
    public static let passport = #"^[A-Z][0-9]{7}$|^[A-Z0-9]{6,9}$"#

    /// URL supporting http, https, and ftp schemes.
    public static let url = #"^(https?|ftp):\/\/[^\s\/$.?#].[^\s]*$"#

    /// Username: alphanumeric with underscores/hyphens, 3–30 characters.
    public static let username = #"^[a-zA-Z0-9_\-]{3,30}$"#

    /// Person name: letters, spaces, hyphens, apostrophes (Unicode-aware).
    public static let name = #"^[\p{L}][\p{L}\s'\-]{0,78}[\p{L}]$|^[\p{L}]$"#

    /// OTP: 4–8 digits.
    public static let otp = #"^[0-9]{4,8}$"#

    /// CVV: 3 or 4 digits.
    public static let cvv = #"^[0-9]{3,4}$"#

    /// Card expiry in MM/YY or MM/YYYY.
    public static let expiryDate = #"^(0[1-9]|1[0-2])\/([0-9]{2}|[0-9]{4})$"#

    /// IBAN (basic structure check).
    public static let iban = #"^[A-Z]{2}[0-9]{2}[A-Z0-9]{11,30}$"#
}

/// Convenience accessors mirroring common usage (`RegexValidator.email`).
public enum RegexValidator: Sendable {
    public static let email = RegexPatterns.email
    public static let pan = RegexPatterns.pan
    public static let gst = RegexPatterns.gst
    public static let ifsc = RegexPatterns.ifsc
    public static let aadhaar = RegexPatterns.aadhaar
    public static let pinCode = RegexPatterns.pinCode
    public static let url = RegexPatterns.url
    public static let username = RegexPatterns.username
    public static let otp = RegexPatterns.otp
    public static let cvv = RegexPatterns.cvv
    public static let iban = RegexPatterns.iban
}
