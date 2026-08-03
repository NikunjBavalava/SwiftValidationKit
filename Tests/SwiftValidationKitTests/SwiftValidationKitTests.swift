import XCTest
@testable import SwiftValidationKit

final class EmailValidatorTests: XCTestCase {

    func testValidEmail() {
        XCTAssertTrue(Validator.email("abc@gmail.com").isValid)
        XCTAssertTrue(Validator.email("user.name+tag@example.co.uk").isValid)
        XCTAssertTrue(Validator.email("a@b.co").isValid)
    }

    func testInvalidEmailIncomplete() {
        XCTAssertFalse(Validator.email("abc@").isValid)
        XCTAssertFalse(Validator.email("@gmail.com").isValid)
        XCTAssertFalse(Validator.email("abc").isValid)
    }

    func testInvalidEmailConsecutiveDots() {
        XCTAssertFalse(Validator.email("abc..xyz@gmail.com").isValid)
    }

    func testEmptyEmail() {
        let result = Validator.email("")
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.errorKey, "required")
    }

    func testEmailStringExtension() {
        XCTAssertTrue("hello@world.com".isValidEmail)
        XCTAssertFalse("not-an-email".isValidEmail)
    }
}

final class PasswordValidatorTests: XCTestCase {

    func testStrongPassword() {
        let result = Validator.password("Str0ng!Pass")
        XCTAssertTrue(result.isValid)
    }

    func testWeakPasswordTooShort() {
        let result = Validator.password("Ab1!")
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.errorKey, "min_length")
    }

    func testWeakPasswordMissingUppercase() {
        let result = Validator.password("str0ng!pass")
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.errorKey, "contains_uppercase")
    }

    func testWeakPasswordMissingNumber() {
        let result = Validator.password("Strong!Pass")
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.errorKey, "contains_number")
    }

    func testPasswordStrengthLevels() {
        let weak = PasswordStrength.evaluate("abc")
        XCTAssertEqual(weak.level, .weak)

        let medium = PasswordStrength.evaluate("Abcdef12")
        XCTAssertTrue(medium.level >= .medium || medium.score >= 40)

        let strong = PasswordStrength.evaluate("Str0ng!Pass99")
        XCTAssertTrue(strong.level >= .strong)
        XCTAssertTrue(strong.score >= 60)
    }

    func testPasswordStrengthScore() {
        let result = PasswordStrength.evaluate("VeryStr0ng!Password#2024")
        XCTAssertTrue(result.score > 0)
        XCTAssertTrue(result.score <= 100)
        XCTAssertEqual("test".passwordStrength.score, PasswordStrength.evaluate("test").score)
    }

    func testFluentPasswordBuilder() {
        let result = Validator()
            .required()
            .minLength(8)
            .maxLength(20)
            .containsUppercase()
            .containsLowercase()
            .containsNumber()
            .containsSpecialCharacter()
            .validate("GoodPass1!")
        XCTAssertTrue(result.isValid)
    }

    func testFluentMaxLengthFailure() {
        let result = Validator()
            .maxLength(5)
            .validate("toolong")
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.errorKey, "max_length")
    }
}

final class PhoneValidatorTests: XCTestCase {

    func testValidIndianPhone() {
        XCTAssertTrue(Validator.phone("9876543210", country: .india).isValid)
        XCTAssertTrue(Validator.phone("+91 98765 43210", country: .india).isValid)
        XCTAssertTrue(Validator.phone("919876543210", country: .india).isValid)
    }

    func testInvalidIndianPhone() {
        XCTAssertFalse(Validator.phone("5876543210", country: .india).isValid) // starts with 5
        XCTAssertFalse(Validator.phone("12345", country: .india).isValid)
    }

    func testValidUSPhone() {
        XCTAssertTrue(Validator.phone("2125551234", country: .us).isValid)
        XCTAssertTrue(Validator.phone("+1 (212) 555-1234", country: .us).isValid)
    }

    func testValidUKPhone() {
        XCTAssertTrue(Validator.phone("7123456789", country: .uk).isValid)
        XCTAssertTrue(Validator.phone("+44 7123 456789", country: .uk).isValid)
    }

    func testEmptyPhone() {
        XCTAssertFalse(Validator.phone("").isValid)
    }
}

final class URLValidatorTests: XCTestCase {

    func testValidURLs() {
        XCTAssertTrue(Validator.url("https://example.com").isValid)
        XCTAssertTrue(Validator.url("http://example.com/path").isValid)
        XCTAssertTrue(Validator.url("ftp://files.example.com").isValid)
    }

    func testInvalidURLs() {
        XCTAssertFalse(Validator.url("example.com").isValid)
        XCTAssertFalse(Validator.url("javascript:alert(1)").isValid)
        XCTAssertFalse(Validator.url("").isValid)
        XCTAssertFalse(Validator.url("not a url").isValid)
    }
}

final class IndianValidatorTests: XCTestCase {

    func testValidPAN() {
        XCTAssertTrue(Validator.pan("ABCDE1234F").isValid)
        XCTAssertTrue(Validator.pan("abcde1234f").isValid) // case-insensitive
    }

    func testInvalidPAN() {
        XCTAssertFalse(Validator.pan("ABCD1234F").isValid)
        XCTAssertFalse(Validator.pan("ABCDE12345").isValid)
        XCTAssertFalse(Validator.pan("").isValid)
    }

    func testValidGST() {
        XCTAssertTrue(Validator.gst("22AAAAA0000A1Z5").isValid)
        XCTAssertTrue(Validator.gst("27AAPFU0939F1ZV").isValid)
    }

    func testInvalidGST() {
        XCTAssertFalse(Validator.gst("22AAAAA0000A1Z").isValid)
        XCTAssertFalse(Validator.gst("99AAAAA0000A1Z5").isValid) // invalid state
        XCTAssertFalse(Validator.gst("").isValid)
    }

    func testValidIFSC() {
        XCTAssertTrue(Validator.ifsc("HDFC0001234").isValid)
        XCTAssertTrue(Validator.ifsc("SBIN0000456").isValid)
    }

    func testInvalidIFSC() {
        XCTAssertFalse(Validator.ifsc("HDFC001234").isValid)
        XCTAssertFalse(Validator.ifsc("hdfc").isValid)
        XCTAssertFalse(Validator.ifsc("").isValid)
    }

    func testValidPINCode() {
        XCTAssertTrue(Validator.pinCode("380015").isValid)
        XCTAssertTrue(Validator.pinCode("110001").isValid)
    }

    func testInvalidPINCode() {
        XCTAssertFalse(Validator.pinCode("012345").isValid) // leading zero
        XCTAssertFalse(Validator.pinCode("1234").isValid)
        XCTAssertFalse(Validator.pinCode("").isValid)
    }

    func testValidAadhaarWithChecksum() {
        XCTAssertTrue(Validator.aadhaar("234567890124", verifyChecksum: true).isValid)
        XCTAssertTrue(Validator.aadhaar("212345678901", verifyChecksum: true).isValid)
    }

    func testValidAadhaarWithoutChecksum() {
        XCTAssertTrue(Validator.aadhaar("234567890123", verifyChecksum: false).isValid)
    }

    func testInvalidAadhaar() {
        XCTAssertFalse(Validator.aadhaar("123456789012", verifyChecksum: false).isValid) // starts with 1
        XCTAssertFalse(Validator.aadhaar("234567890123", verifyChecksum: true).isValid) // bad checksum
        XCTAssertFalse(Validator.aadhaar("").isValid)
    }

    func testValidVehicleNumber() {
        XCTAssertTrue(Validator.vehicleNumber("GJ01AB1234").isValid)
        XCTAssertTrue(Validator.vehicleNumber("MH 12 DE 1433").isValid)
    }

    func testInvalidVehicleNumber() {
        XCTAssertFalse(Validator.vehicleNumber("1234").isValid)
        XCTAssertFalse(Validator.vehicleNumber("").isValid)
    }

    func testValidPassport() {
        XCTAssertTrue(Validator.passport("A1234567").isValid)
    }

    func testInvalidPassport() {
        XCTAssertFalse(Validator.passport("").isValid)
        XCTAssertFalse(Validator.passport("12").isValid)
    }

    func testStringExtensions() {
        XCTAssertTrue("ABCDE1234F".isValidPAN)
        XCTAssertTrue("HDFC0001234".isValidIFSC)
        XCTAssertTrue("22AAAAA0000A1Z5".isValidGST)
        XCTAssertTrue("234567890124".isValidAadhaar)
    }
}

final class CreditCardValidatorTests: XCTestCase {

    // Visa test number (Luhn-valid)
    private let visa = "4111111111111111"
    // MasterCard test number
    private let masterCard = "5500000000000004"
    // Amex test number
    private let amex = "378282246310005"
    // RuPay (60 prefix, Luhn-valid)
    private let ruPay = "6074815512345678"

    func testValidVisa() {
        let detailed = CreditCardValidator.detailed(visa)
        XCTAssertTrue(detailed.isValid)
        XCTAssertEqual(detailed.cardType, .visa)
    }

    func testValidMasterCard() {
        let detailed = CreditCardValidator.detailed(masterCard)
        XCTAssertTrue(detailed.isValid)
        XCTAssertEqual(detailed.cardType, .masterCard)
    }

    func testValidAmex() {
        let detailed = CreditCardValidator.detailed(amex)
        XCTAssertTrue(detailed.isValid)
        XCTAssertEqual(detailed.cardType, .amex)
    }

    func testValidRuPay() {
        let detailed = CreditCardValidator.detailed(ruPay)
        XCTAssertTrue(detailed.isValid)
        XCTAssertEqual(detailed.cardType, .ruPay)
    }

    func testLuhnAlgorithm() {
        XCTAssertTrue(LuhnAlgorithm.isValid("4111111111111111"))
        XCTAssertFalse(LuhnAlgorithm.isValid("4111111111111112"))
        XCTAssertFalse(LuhnAlgorithm.isValid("1234"))
    }

    func testInvalidCreditCard() {
        XCTAssertFalse(Validator.creditCard("1234567890123456").isValid)
        XCTAssertFalse(Validator.creditCard("").isValid)
    }

    func testCardDetection() {
        XCTAssertEqual(CreditCardValidator.detectType("4111"), .visa)
        XCTAssertEqual(CreditCardValidator.detectType("5500"), .masterCard)
        XCTAssertEqual(CreditCardValidator.detectType("3782"), .amex)
        XCTAssertEqual(CreditCardValidator.detectType("6080"), .ruPay)
        XCTAssertEqual(CreditCardValidator.detectType("6011"), .discover)
    }

    func testCVV() {
        XCTAssertTrue(Validator.cvv("123").isValid)
        XCTAssertTrue(Validator.cvv("1234", cardType: .amex).isValid)
        XCTAssertFalse(Validator.cvv("12").isValid)
        XCTAssertFalse(Validator.cvv("123", cardType: .amex).isValid)
    }

    func testExpiryDate() {
        XCTAssertTrue(Validator.expiryDate("12/99").isValid)
        XCTAssertTrue(Validator.expiryDate("01/2099").isValid)
        XCTAssertFalse(Validator.expiryDate("13/25").isValid)
        XCTAssertFalse(Validator.expiryDate("01/20").isValid) // past
        XCTAssertFalse(Validator.expiryDate("").isValid)
    }

    func testSpacesAndDashesInCard() {
        XCTAssertTrue(Validator.creditCard("4111 1111 1111 1111").isValid)
        XCTAssertTrue(Validator.creditCard("4111-1111-1111-1111").isValid)
    }
}

final class CommonValidatorTests: XCTestCase {

    func testUsername() {
        XCTAssertTrue(Validator.username("john_doe").isValid)
        XCTAssertTrue(Validator.username("user-123").isValid)
        XCTAssertFalse(Validator.username("ab").isValid)
        XCTAssertFalse(Validator.username("").isValid)
    }

    func testUsernameRule() {
        let result = Validator().addRule(UsernameRule()).validate("valid_user")
        XCTAssertTrue(result.isValid)
    }

    func testName() {
        XCTAssertTrue(Validator.name("John Doe").isValid)
        XCTAssertTrue(Validator.name("José").isValid)
        XCTAssertTrue(Validator.name("O'Brien").isValid)
        XCTAssertFalse(Validator.name("").isValid)
        XCTAssertFalse(Validator.name("123").isValid)
    }

    func testUnicodeName() {
        XCTAssertTrue(Validator.name("राज").isValid)
        XCTAssertTrue(Validator.name("佐藤").isValid)
    }

    func testAge() {
        XCTAssertTrue(Validator.age("25").isValid)
        XCTAssertTrue(Validator.age("18", min: 18, max: 65).isValid)
        XCTAssertFalse(Validator.age("10", min: 18, max: 65).isValid)
        XCTAssertFalse(Validator.age("abc").isValid)
        XCTAssertFalse(Validator.age("").isValid)
    }

    func testDate() {
        XCTAssertTrue(Validator.date("2024-01-15").isValid)
        XCTAssertTrue(Validator.date("15/01/2024", format: "dd/MM/yyyy").isValid)
        XCTAssertFalse(Validator.date("2024-13-01").isValid)
        XCTAssertFalse(Validator.date("not-a-date").isValid)
        XCTAssertFalse(Validator.date("").isValid)
    }

    func testOTP() {
        XCTAssertTrue(Validator.otp("123456").isValid)
        XCTAssertTrue(Validator.otp("1234", length: 4).isValid)
        XCTAssertFalse(Validator.otp("12").isValid)
        XCTAssertFalse(Validator.otp("12345", length: 6).isValid)
        XCTAssertFalse(Validator.otp("").isValid)
    }

    func testIBAN() {
        // Valid GB IBAN
        XCTAssertTrue(Validator.iban("GB82WEST12345698765432").isValid)
        XCTAssertTrue(Validator.iban("GB82 WEST 1234 5698 7654 32").isValid)
        XCTAssertFalse(Validator.iban("GB82WEST12345698765431").isValid) // bad checksum
        XCTAssertFalse(Validator.iban("").isValid)
    }

    func testEmptyStringAcrossValidators() {
        XCTAssertFalse(Validator.email("").isValid)
        XCTAssertFalse(Validator.password("").isValid)
        XCTAssertFalse(Validator.pan("").isValid)
        XCTAssertFalse(Validator.url("").isValid)
    }

    func testRegexValidatorAliases() {
        XCTAssertFalse(RegexValidator.email.isEmpty)
        XCTAssertFalse(RegexValidator.pan.isEmpty)
        XCTAssertFalse(RegexValidator.gst.isEmpty)
        XCTAssertFalse(RegexValidator.ifsc.isEmpty)
    }

    func testValidateAllCollectsFailures() {
        let failures = Validator()
            .minLength(10)
            .containsUppercase()
            .containsNumber()
            .validateAll("short")
        XCTAssertEqual(failures.count, 3)
    }

    func testValidationResultDescription() {
        XCTAssertTrue(ValidationResult.valid.description.contains("valid"))
        let invalid = ValidationResult.invalid("oops")
        XCTAssertTrue(invalid.description.contains("oops"))
    }

    func testLibraryVersion() {
        XCTAssertEqual(SwiftValidationKit.version, "1.0.0")
    }
}

final class LocalizationTests: XCTestCase {

    override func tearDown() {
        ValidationLocalization.shared.language = .english
        super.tearDown()
    }

    func testEnglishMessages() {
        ValidationLocalization.shared.language = .english
        let result = Validator().required().validate("")
        XCTAssertEqual(result.message, "This field is required.")
    }

    func testFrenchMessages() {
        ValidationLocalization.shared.language = .french
        let result = Validator().required().validate("")
        XCTAssertEqual(result.message, "Ce champ est obligatoire.")
    }

    func testGermanMessages() {
        ValidationLocalization.shared.language = .german
        let result = Validator().required().validate("")
        XCTAssertEqual(result.message, "Dieses Feld ist erforderlich.")
    }

    func testSpanishMessages() {
        ValidationLocalization.shared.language = .spanish
        let result = Validator().required().validate("")
        XCTAssertEqual(result.message, "Este campo es obligatorio.")
    }

    func testHindiMessages() {
        ValidationLocalization.shared.language = .hindi
        let result = Validator().required().validate("")
        XCTAssertEqual(result.message, "यह फ़ील्ड आवश्यक है।")
    }

    func testParameterizedMessages() {
        ValidationLocalization.shared.language = .english
        let result = Validator().minLength(8).validate("ab")
        XCTAssertEqual(result.message, "Must be at least 8 characters.")
    }

    func testCustomMessages() {
        let email = Validator.email("bad", message: "Enter a valid email")
        XCTAssertFalse(email.isValid)
        XCTAssertEqual(email.message, "Enter a valid email")

        let fluent = Validator()
            .required(message: "Name is required")
            .minLength(3, message: "Name is too short")
            .validate("")
        XCTAssertEqual(fluent.message, "Name is required")

        let short = Validator()
            .minLength(5, message: "Too short yaar")
            .validate("ab")
        XCTAssertEqual(short.message, "Too short yaar")
    }
}

final class VerhoeffTests: XCTestCase {

    func testVerhoeffValid() {
        XCTAssertTrue(VerhoeffAlgorithm.isValid("234567890124"))
        XCTAssertTrue(VerhoeffAlgorithm.isValid("999999999999"))
    }

    func testVerhoeffInvalid() {
        XCTAssertFalse(VerhoeffAlgorithm.isValid("234567890123"))
        XCTAssertFalse(VerhoeffAlgorithm.isValid("abc"))
        XCTAssertFalse(VerhoeffAlgorithm.isValid(""))
    }
}
