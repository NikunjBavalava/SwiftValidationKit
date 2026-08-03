import Foundation
import SwiftValidationKit

// ============================================================
// SwiftValidationKit — Examples for ALL validators
// ============================================================

// MARK: - 1. Email
let emailOK = Validator.email("abc@gmail.com")
// → isValid: true

let emailBad = Validator.email("abc@", message: "Enter a valid email")
// → isValid: false, message: "Enter a valid email"

// Rejected: "abc@", "@gmail.com", "abc", "abc..xyz@gmail.com"


// MARK: - 2. Password
let passwordOK = Validator.password("Str0ng!Pass")
// → isValid: true

let passwordBad = Validator.password("weak", message: "Password is too weak")
// → isValid: false

// Strength score
let strength = PasswordStrength.evaluate("Str0ng!Pass")
print(strength.score)   // 0…100
print(strength.level)   // Weak | Medium | Strong | Very Strong


// MARK: - 3. Phone (India / US / UK)
let phoneIN = Validator.phone("9876543210", country: .india)
let phoneUS = Validator.phone("+1 (212) 555-1234", country: .us)
let phoneUK = Validator.phone("+44 7123 456789", country: .uk)
let phoneBad = Validator.phone("12345", country: .india, message: "Invalid mobile number")


// MARK: - 4. URL (http / https / ftp)
let urlOK = Validator.url("https://example.com")
let urlFTP = Validator.url("ftp://files.example.com")
let urlBad = Validator.url("example.com", message: "Enter a full URL with https://")


// MARK: - 5. Username
let usernameOK = Validator.username("john_doe")
let usernameBad = Validator.username("ab", message: "Username must be 3–30 characters")


// MARK: - 6. Name
let nameOK = Validator.name("John Doe")
let nameUnicode = Validator.name("राज कुमार")
let nameBad = Validator.name("123", message: "Enter a valid name")


// MARK: - 7. Age
let ageOK = Validator.age("25")
let ageRange = Validator.age("17", min: 18, max: 65, message: "You must be 18+")
// → isValid: false


// MARK: - 8. Date
let dateOK = Validator.date("2024-01-15")                          // default yyyy-MM-dd
let dateCustom = Validator.date("15/01/2024", format: "dd/MM/yyyy")
let dateBad = Validator.date("2024-13-01", message: "Invalid date")


// MARK: - 9. OTP
let otpOK = Validator.otp("123456")
let otp4 = Validator.otp("4582", length: 4)
let otpBad = Validator.otp("12", message: "Enter a valid OTP")


// MARK: - 10. Credit Card (Luhn + brand detection)
let card = CreditCardValidator.detailed("4111111111111111")
print(card.isValid)    // true
print(card.cardType)   // .visa

Validator.creditCard("5500000000000004")          // MasterCard
Validator.creditCard("378282246310005")           // Amex
Validator.creditCard("6074815512345678")          // RuPay
Validator.creditCard("1234567890123456", message: "Invalid card number")

// Detect brand only
CreditCardValidator.detectType("4111")            // .visa
LuhnAlgorithm.isValid("4111111111111111")         // true


// MARK: - 11. CVV
let cvvOK = Validator.cvv("123")
let cvvAmex = Validator.cvv("1234", cardType: .amex)
let cvvBad = Validator.cvv("12", message: "Enter a valid CVV")


// MARK: - 12. Expiry Date (MM/YY or MM/YYYY)
let expiryOK = Validator.expiryDate("12/99")
let expiryBad = Validator.expiryDate("01/20", message: "Card has expired")


// MARK: - 13. IBAN
let ibanOK = Validator.iban("GB82WEST12345698765432")
let ibanBad = Validator.iban("GB82WEST12345698765431", message: "Invalid IBAN")


// MARK: - 14. PAN (India)
let panOK = Validator.pan("ABCDE1234F")
let panBad = Validator.pan("ABCD1234F", message: "Invalid PAN")


// MARK: - 15. Aadhaar (India + Verhoeff checksum)
let aadhaarOK = Validator.aadhaar("234567890124")
let aadhaarFormatOnly = Validator.aadhaar("234567890123", verifyChecksum: false)
let aadhaarBad = Validator.aadhaar("123456789012", message: "Invalid Aadhaar")


// MARK: - 16. GST (India)
let gstOK = Validator.gst("22AAAAA0000A1Z5")
let gstBad = Validator.gst("22AAAAA0000A1Z", message: "Invalid GST number")


// MARK: - 17. IFSC (India)
let ifscOK = Validator.ifsc("HDFC0001234")
let ifscBad = Validator.ifsc("HDFC001234", message: "Invalid IFSC code")


// MARK: - 18. PIN Code (India)
let pinOK = Validator.pinCode("380015")
let pinBad = Validator.pinCode("012345", message: "Invalid PIN code")


// MARK: - 19. Vehicle Number (India)
let vehicleOK = Validator.vehicleNumber("GJ01AB1234")
let vehicleBad = Validator.vehicleNumber("1234", message: "Invalid vehicle number")


// MARK: - 20. Passport
let passportOK = Validator.passport("A1234567")
let passportBad = Validator.passport("12", message: "Invalid passport number")


// ============================================================
// Fluent Builder (custom rules + custom messages)
// ============================================================

let fluent = Validator()
    .required(message: "This field is required")
    .minLength(8, message: "Must be at least 8 characters")
    .maxLength(20, message: "Must be at most 20 characters")
    .containsUppercase(message: "Add one capital letter")
    .containsLowercase(message: "Add one small letter")
    .containsNumber(message: "Add one number")
    .containsSpecialCharacter(message: "Add one special character (!@#)")
    .regex(#"^[A-Za-z0-9!@#$%]+$"#, message: "Invalid characters")
    .validate("MyP@ssw0rd")

if fluent.isValid {
    print("Success")
} else {
    print(fluent.message ?? "Invalid")
}


// ============================================================
// Custom Rule
// ============================================================

struct UsernameRule: ValidationRule {
    func validate(_ value: String) -> ValidationResult {
        Validator.username(value, message: "Choose a valid username")
    }
}

let custom = Validator()
    .addRule(UsernameRule())
    .validate("john_doe")


// ============================================================
// Localization
// ============================================================

ValidationLocalization.shared.language = .hindi
Validator().required().validate("").message
// → "यह फ़ील्ड आवश्यक है।"

ValidationLocalization.shared.language = .english


// ============================================================
// String Extensions
// ============================================================

"abc@gmail.com".isValidEmail      // true
"ABCDE1234F".isValidPAN           // true
"HDFC0001234".isValidIFSC         // true
"22AAAAA0000A1Z5".isValidGST      // true
"234567890124".isValidAadhaar     // true
"https://apple.com".isValidURL    // true
"MyP@ssw0rd".passwordStrength.level


// ============================================================
// SwiftUI (in your View)
// ============================================================
/*
import SwiftUI
import SwiftValidationKit

struct SignUpView: View {
    @State private var email = ""
    @State private var pan = ""

    var body: some View {
        Form {
            ValidatedTextField("Email", text: $email) {
                Validator.email($0, message: "Enter a valid email")
            }

            TextField("PAN", text: $pan)
                .validated(text: $pan) {
                    Validator.pan($0, message: "Invalid PAN")
                }
        }
    }
}
*/
