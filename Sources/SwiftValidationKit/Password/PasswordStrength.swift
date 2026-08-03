import Foundation

/// Password strength classification.
public enum PasswordStrengthLevel: String, Sendable, Comparable, CaseIterable {
    case weak = "Weak"
    case medium = "Medium"
    case strong = "Strong"
    case veryStrong = "Very Strong"

    private var rank: Int {
        switch self {
        case .weak: return 0
        case .medium: return 1
        case .strong: return 2
        case .veryStrong: return 3
        }
    }

    public static func < (lhs: PasswordStrengthLevel, rhs: PasswordStrengthLevel) -> Bool {
        lhs.rank < rhs.rank
    }
}

/// Analyzes password strength and produces a 0–100 score.
public struct PasswordStrength: Sendable, Equatable {
    /// Numeric score from 0 (weakest) to 100 (strongest).
    public let score: Int

    /// Discrete strength level derived from the score.
    public let level: PasswordStrengthLevel

    /// Individual criteria feedback.
    public let feedback: [String]

    public init(score: Int, level: PasswordStrengthLevel, feedback: [String] = []) {
        self.score = min(100, max(0, score))
        self.level = level
        self.feedback = feedback
    }

    /// Evaluates the strength of a password string.
    public static func evaluate(_ password: String) -> PasswordStrength {
        var score = 0
        var feedback: [String] = []

        let length = password.count
        if length >= 8 { score += 15 } else { feedback.append(L10n("min_length", "8")) }
        if length >= 12 { score += 10 }
        if length >= 16 { score += 10 }

        let hasUpper = password.rangeOfCharacter(from: .uppercaseLetters) != nil
        let hasLower = password.rangeOfCharacter(from: .lowercaseLetters) != nil
        let hasDigit = password.rangeOfCharacter(from: .decimalDigits) != nil
        let hasSpecial = password.rangeOfCharacter(from: CharacterSet.alphanumerics.inverted) != nil

        if hasUpper { score += 15 } else { feedback.append(L10n("contains_uppercase")) }
        if hasLower { score += 15 } else { feedback.append(L10n("contains_lowercase")) }
        if hasDigit { score += 15 } else { feedback.append(L10n("contains_number")) }
        if hasSpecial { score += 20 } else { feedback.append(L10n("contains_special")) }

        // Diversity bonus
        var charsetCount = 0
        if hasUpper { charsetCount += 1 }
        if hasLower { charsetCount += 1 }
        if hasDigit { charsetCount += 1 }
        if hasSpecial { charsetCount += 1 }
        if charsetCount >= 3 { score += 5 }
        if charsetCount == 4 { score += 5 }

        // Penalize common patterns
        let lower = password.lowercased()
        let common = ["password", "123456", "qwerty", "admin", "letmein", "welcome"]
        if common.contains(where: { lower.contains($0) }) {
            score = max(0, score - 30)
            feedback.append("Avoid common password patterns.")
        }

        // Penalize repeated characters
        if hasRepeatedCharacters(password) {
            score = max(0, score - 10)
        }

        score = min(100, score)

        let level: PasswordStrengthLevel
        switch score {
        case 0..<40: level = .weak
        case 40..<60: level = .medium
        case 60..<80: level = .strong
        default: level = .veryStrong
        }

        return PasswordStrength(score: score, level: level, feedback: feedback)
    }

    private static func hasRepeatedCharacters(_ password: String) -> Bool {
        let chars = Array(password)
        guard chars.count >= 3 else { return false }
        for i in 0..<(chars.count - 2) {
            if chars[i] == chars[i + 1] && chars[i] == chars[i + 2] {
                return true
            }
        }
        return false
    }
}
