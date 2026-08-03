import Foundation

extension String {

    /// Returns `true` if this string is a valid email.
    public var isValidEmail: Bool {
        Validator.email(self).isValid
    }

    /// Returns `true` if this string is a valid PAN.
    public var isValidPAN: Bool {
        Validator.pan(self).isValid
    }

    /// Returns `true` if this string is a valid GSTIN.
    public var isValidGST: Bool {
        Validator.gst(self).isValid
    }

    /// Returns `true` if this string is a valid IFSC code.
    public var isValidIFSC: Bool {
        Validator.ifsc(self).isValid
    }

    /// Returns `true` if this string is a valid Aadhaar number.
    public var isValidAadhaar: Bool {
        Validator.aadhaar(self).isValid
    }

    /// Returns `true` if this string is a valid URL.
    public var isValidURL: Bool {
        Validator.url(self).isValid
    }

    /// Returns password strength for this string.
    public var passwordStrength: PasswordStrength {
        PasswordStrength.evaluate(self)
    }
}
