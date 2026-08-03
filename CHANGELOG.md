# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-08-03

### Added

- Fluent `Validator` builder with composable rules (`required`, `minLength`, `maxLength`, character composition, regex)
- Convenience static validators for email, password, phone, URL, username, name, age, date, OTP
- Credit card validation with Luhn algorithm and brand detection (Visa, MasterCard, Amex, RuPay, Discover)
- CVV and expiry date validators
- Optional IBAN validation with ISO 13616 mod-97 check
- India-specific validators: PAN, Aadhaar (Verhoeff checksum), GST, IFSC, PIN code, vehicle number, passport
- Phone validation for India, US, and UK with configurable country rules
- Password strength scoring (`Weak` → `Very Strong`)
- Localization for English, French, German, Spanish, and Hindi
- SwiftUI `ValidatedTextField` and `.validated` view modifier
- String convenience extensions (`isValidEmail`, `isValidPAN`, etc.)
- 50+ XCTest unit tests
