import Foundation

/// Validates credit card numbers using brand detection and the Luhn algorithm.
public enum CreditCardValidator: Sendable {

    /// Result including detected card type.
    public struct DetailedResult: Sendable, Equatable {
        public let result: ValidationResult
        public let cardType: CreditCardType

        public var isValid: Bool { result.isValid }
    }

    public static func validate(_ value: String) -> ValidationResult {
        detailed(value).result
    }

    /// Validates and returns both the result and detected card brand.
    public static func detailed(_ value: String) -> DetailedResult {
        let digits = value.filter(\.isNumber)
        let cardType = CreditCardDetector.detect(digits)

        guard !digits.isEmpty else {
            return DetailedResult(
                result: .invalid(L10n("required"), errorKey: "required"),
                cardType: .unknown
            )
        }

        guard cardType.numberLength.contains(digits.count) || cardType == .unknown && (13...19).contains(digits.count) else {
            return DetailedResult(
                result: .invalid(L10n("credit_card"), errorKey: "credit_card"),
                cardType: cardType
            )
        }

        guard LuhnAlgorithm.isValid(digits) else {
            return DetailedResult(
                result: .invalid(L10n("credit_card"), errorKey: "credit_card"),
                cardType: cardType
            )
        }

        return DetailedResult(result: .valid, cardType: cardType)
    }

    /// Detects the card brand without validating.
    public static func detectType(_ value: String) -> CreditCardType {
        CreditCardDetector.detect(value)
    }
}

/// Validates CVV / CVC codes.
public enum CVVValidator: Sendable {

    public static func validate(_ value: String, cardType: CreditCardType? = nil) -> ValidationResult {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }

        let expectedLength = cardType?.cvvLength
        if let expectedLength {
            guard trimmed.count == expectedLength, trimmed.allSatisfy(\.isNumber) else {
                return .invalid(L10n("cvv"), errorKey: "cvv")
            }
            return .valid
        }

        return RegexRule(RegexPatterns.cvv, errorKey: "cvv").validate(trimmed)
    }
}

/// Validates credit card expiry dates (MM/YY or MM/YYYY).
public enum ExpiryDateValidator: Sendable {

    public static func validate(_ value: String, referenceDate: Date = Date()) -> ValidationResult {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }

        let regexResult = RegexRule(RegexPatterns.expiryDate, errorKey: "expiry_date").validate(trimmed)
        guard regexResult.isValid else { return regexResult }

        let parts = trimmed.split(separator: "/")
        guard parts.count == 2,
              let month = Int(parts[0]) else {
            return .invalid(L10n("expiry_date"), errorKey: "expiry_date")
        }

        var year = Int(parts[1]) ?? 0
        if parts[1].count == 2 {
            year += 2000
        }

        let calendar = Calendar(identifier: .gregorian)
        var components = DateComponents()
        components.year = year
        components.month = month
        components.day = 1

        guard let expiryStart = calendar.date(from: components),
              let expiryEnd = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: expiryStart) else {
            return .invalid(L10n("expiry_date"), errorKey: "expiry_date")
        }

        // Compare against end of expiry month
        let refComponents = calendar.dateComponents([.year, .month, .day], from: referenceDate)
        guard let today = calendar.date(from: refComponents) else {
            return .invalid(L10n("expiry_date"), errorKey: "expiry_date")
        }

        if today > expiryEnd {
            return .invalid(L10n("expiry_past"), errorKey: "expiry_past")
        }

        return .valid
    }
}

/// Validates International Bank Account Numbers (IBAN).
public enum IBANValidator: Sendable {

    public static func validate(_ value: String) -> ValidationResult {
        let cleaned = value
            .uppercased()
            .filter { !$0.isWhitespace }

        guard !cleaned.isEmpty else {
            return .invalid(L10n("required"), errorKey: "required")
        }

        let structure = RegexRule(RegexPatterns.iban, errorKey: "iban").validate(cleaned)
        guard structure.isValid else { return structure }

        // ISO 13616 mod-97 check
        let rearranged = String(cleaned.dropFirst(4) + cleaned.prefix(4))
        var numeric = ""
        for char in rearranged {
            if let digit = char.wholeNumberValue {
                numeric += String(digit)
            } else if let ascii = char.asciiValue, char.isLetter {
                numeric += String(Int(ascii) - 55) // A=10 … Z=35
            } else {
                return .invalid(L10n("iban"), errorKey: "iban")
            }
        }

        guard mod97(numeric) == 1 else {
            return .invalid(L10n("iban"), errorKey: "iban")
        }

        return .valid
    }

    /// Computes `number mod 97` for arbitrarily large digit strings.
    private static func mod97(_ number: String) -> Int {
        var remainder = 0
        for char in number {
            guard let digit = char.wholeNumberValue else { return -1 }
            remainder = (remainder * 10 + digit) % 97
        }
        return remainder
    }
}
