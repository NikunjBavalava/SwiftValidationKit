# SwiftValidationKit

A lightweight, extensible Swift Package for validating user input with a clean, fluent API.

Supports common international validations **and** India-specific identifiers — production-ready for forms, onboarding, and fintech apps.

[![Swift 6](https://img.shields.io/badge/Swift-6.0-orange.svg)](https://swift.org)
[![Platforms](https://img.shields.io/badge/Platforms-iOS%2015+%20|%20macOS%20|%20tvOS%20|%20watchOS%20|%20Linux-lightgrey.svg)](Package.swift)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

## Features

| Category | Validators |
|---|---|
| **Identity** | Email, Username, Name, Age, Date, OTP |
| **Security** | Password (+ strength score), Phone (IN / US / UK) |
| **Web** | URL (`http`, `https`, `ftp`) |
| **Payments** | Credit Card (Luhn + Visa / MasterCard / Amex / RuPay), CVV, Expiry, IBAN |
| **India** | PAN, Aadhaar (Verhoeff), GST, IFSC, PIN Code, Vehicle Number, Passport |
| **DX** | Fluent builder, custom rules, localization (EN / FR / DE / ES / HI), SwiftUI |

## Installation

### Xcode

1. **File → Add Package Dependencies…**
2. Paste: `https://github.com/NikunjBavalava/SwiftValidationKit`
3. Choose version **Up to Next Major** from `1.0.0`
4. Add the **SwiftValidationKit** product to your app target

### Package.swift

```swift
dependencies: [
    .package(
        url: "https://github.com/NikunjBavalava/SwiftValidationKit.git",
        from: "1.0.0"
    )
]
```

Then add the product to your target:

```swift
.target(
    name: "YourApp",
    dependencies: [
        .product(name: "SwiftValidationKit", package: "SwiftValidationKit")
    ]
)
```

## Quick Start

```swift
import SwiftValidationKit

let result = Validator.password("Str0ng!Pass")

if result.isValid {
    print("Success")
} else {
    print(result.message ?? "Invalid")
}
```

### Convenience validators

```swift
Validator.email("abc@gmail.com")
Validator.password("Str0ng!Pass")
Validator.phone("9876543210", country: .india)
Validator.pan("ABCDE1234F")
Validator.gst("22AAAAA0000A1Z5")
Validator.ifsc("HDFC0001234")
Validator.aadhaar("234567890124")
Validator.pinCode("380015")
Validator.url("https://example.com")
Validator.creditCard("4111111111111111")
```

### Fluent builder

```swift
let result = Validator()
    .required()
    .minLength(8)
    .maxLength(20)
    .containsUppercase()
    .containsLowercase()
    .containsNumber()
    .containsSpecialCharacter()
    .regex(#"^[A-Za-z0-9!@#$%]+$"#)
    .validate(password)
```

### Custom rules

```swift
struct UsernameRule: ValidationRule {
    func validate(_ value: String) -> ValidationResult {
        Validator.username(value)
    }
}

let result = Validator()
    .addRule(UsernameRule())
    .validate(username)
```

### Validation result

```swift
struct ValidationResult {
    let isValid: Bool
    let message: String?   // localized human-readable message
    let errorKey: String?  // machine-readable key
}
```

## Password Strength

```swift
let strength = PasswordStrength.evaluate("MyP@ssw0rd")
print(strength.score)  // 0…100
print(strength.level)  // Weak | Medium | Strong | Very Strong
print(strength.feedback)
```

## Credit Cards

```swift
let detailed = CreditCardValidator.detailed("4111111111111111")
detailed.isValid      // true
detailed.cardType     // .visa

CreditCardValidator.detectType("5500")  // .masterCard
LuhnAlgorithm.isValid("4111111111111111")
```

Supported brands: **Visa**, **MasterCard**, **Amex**, **RuPay**, **Discover**.

## India-specific validators

```swift
Validator.pan("ABCDE1234F")           // Permanent Account Number
Validator.aadhaar("234567890124")     // 12 digits + Verhoeff checksum
Validator.gst("22AAAAA0000A1Z5")      // GSTIN
Validator.ifsc("HDFC0001234")         // Bank IFSC
Validator.pinCode("380015")           // Postal PIN
Validator.vehicleNumber("GJ01AB1234")
Validator.passport("A1234567")
```

Disable Aadhaar checksum when you only need format checks:

```swift
Validator.aadhaar("234567890123", verifyChecksum: false)
```

## Phone numbers

```swift
Validator.phone("9876543210", country: .india)
Validator.phone("+1 (212) 555-1234", country: .us)
Validator.phone("+44 7123 456789", country: .uk)
```

## Localization

```swift
ValidationLocalization.shared.language = .hindi
Validator().required().validate("").message
// "यह फ़ील्ड आवश्यक है।"

ValidationLocalization.shared.language = .french
// "Ce champ est obligatoire."
```

Languages: English, French, German, Spanish, Hindi.

## SwiftUI

```swift
import SwiftUI
import SwiftValidationKit

struct SignUpView: View {
    @State private var email = ""

    var body: some View {
        ValidatedTextField("Email", text: $email) { value in
            Validator.email(value)
        }
    }
}
```

Or attach validation to any field:

```swift
TextField("PAN", text: $pan)
    .validated(text: $pan) { Validator.pan($0) }
```

## Regex patterns

```swift
RegexValidator.email
RegexValidator.pan
RegexValidator.gst
RegexValidator.ifsc
RegexPatterns.aadhaar
RegexPatterns.pinCode
```

## String extensions

```swift
"abc@gmail.com".isValidEmail
"ABCDE1234F".isValidPAN
"HDFC0001234".isValidIFSC
"MyP@ssw0rd".passwordStrength.level
```

## Requirements

- Swift 6.0+
- iOS 15+ / macOS 12+ / tvOS 15+ / watchOS 8+
- Linux-compatible (core validators; SwiftUI helpers are Apple-only)

## Testing

```bash
swift test
```

The suite includes 50+ tests covering valid/invalid cases, Luhn, Verhoeff, localization, Unicode names, and empty input.

## Project structure

```
SwiftValidationKit/
├── Sources/SwiftValidationKit/
│   ├── Core/           # Validator, ValidationResult, RegexPatterns
│   ├── Rules/          # Composable ValidationRule types
│   ├── Validators/     # Email, Password, Phone, PAN, GST, …
│   ├── CreditCard/     # Luhn, brand detection
│   ├── Password/       # Strength scoring
│   ├── Localization/   # EN / FR / DE / ES / HI
│   ├── Extensions/     # String helpers
│   └── SwiftUI/        # ValidatedTextField
├── Tests/
├── Examples/
├── Package.swift
├── README.md
├── LICENSE
└── CHANGELOG.md
```

## License

MIT — see [LICENSE](LICENSE).
