import Foundation

/// Detected credit card brand.
public enum CreditCardType: String, Sendable, CaseIterable, Equatable {
    case visa = "Visa"
    case masterCard = "MasterCard"
    case amex = "Amex"
    case ruPay = "RuPay"
    case discover = "Discover"
    case unknown = "Unknown"

    /// Expected CVV length for this brand.
    public var cvvLength: Int {
        self == .amex ? 4 : 3
    }

    /// Typical number length (digits only).
    public var numberLength: ClosedRange<Int> {
        switch self {
        case .amex: return 15...15
        case .visa: return 13...19
        case .masterCard: return 16...16
        case .ruPay: return 16...16
        case .discover: return 16...19
        case .unknown: return 13...19
        }
    }
}

/// Luhn (mod-10) checksum used by most payment card numbers.
public enum LuhnAlgorithm: Sendable {

    /// Returns `true` if the digit string passes the Luhn check.
    public static func isValid(_ number: String) -> Bool {
        let digits = number.filter(\.isNumber)
        guard digits.count >= 2 else { return false }

        var sum = 0
        let reversed = digits.reversed().map { Int(String($0))! }

        for (index, digit) in reversed.enumerated() {
            if index % 2 == 1 {
                let doubled = digit * 2
                sum += doubled > 9 ? doubled - 9 : doubled
            } else {
                sum += digit
            }
        }
        return sum % 10 == 0
    }
}

/// Detects card brand from the card number prefix (BIN / IIN).
public enum CreditCardDetector: Sendable {

    /// Identifies the card type from a number string (spaces/dashes ignored).
    public static func detect(_ number: String) -> CreditCardType {
        let digits = number.filter(\.isNumber)
        guard !digits.isEmpty else { return .unknown }

        if digits.hasPrefix("4") {
            return .visa
        }

        // MasterCard: 51–55 or 2221–2720
        if let prefix2 = Int(digits.prefix(2)), (51...55).contains(prefix2) {
            return .masterCard
        }
        if digits.count >= 4, let prefix4 = Int(digits.prefix(4)), (2221...2720).contains(prefix4) {
            return .masterCard
        }

        // Amex: 34 or 37
        if digits.hasPrefix("34") || digits.hasPrefix("37") {
            return .amex
        }

        // Discover: 6011, 644–649 (checked before RuPay 60/65)
        if digits.hasPrefix("6011") {
            return .discover
        }
        if digits.count >= 3, let prefix3 = Int(digits.prefix(3)), (644...649).contains(prefix3) {
            return .discover
        }

        // RuPay: 60, 65, 81, 82, 508
        if digits.hasPrefix("60") || digits.hasPrefix("65")
            || digits.hasPrefix("81") || digits.hasPrefix("82")
            || digits.hasPrefix("508") {
            return .ruPay
        }

        return .unknown
    }
}
