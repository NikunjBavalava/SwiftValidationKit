import Foundation

/// Supported localization languages for validation messages.
public enum ValidationLanguage: String, Sendable, CaseIterable {
    case english = "en"
    case french = "fr"
    case german = "de"
    case spanish = "es"
    case hindi = "hi"
}

/// Manages localized validation error messages.
public final class ValidationLocalization: @unchecked Sendable {
    public static let shared = ValidationLocalization()

    /// Currently active language. Defaults to English.
    public var language: ValidationLanguage = .english

    private init() {}

    /// Returns a localized message for the given error key.
    public func message(for key: String, arguments: [String] = []) -> String {
        let template = Self.messages[language]?[key]
            ?? Self.messages[.english]?[key]
            ?? key
        return format(template, arguments: arguments)
    }

    private func format(_ template: String, arguments: [String]) -> String {
        var result = template
        for (index, arg) in arguments.enumerated() {
            result = result.replacingOccurrences(of: "{\(index)}", with: arg)
        }
        return result
    }

    // MARK: - Message Catalog

    private static let messages: [ValidationLanguage: [String: String]] = [
        .english: [
            "required": "This field is required.",
            "min_length": "Must be at least {0} characters.",
            "max_length": "Must be at most {0} characters.",
            "exact_length": "Must be exactly {0} characters.",
            "contains_uppercase": "Must contain at least one uppercase letter.",
            "contains_lowercase": "Must contain at least one lowercase letter.",
            "contains_number": "Must contain at least one number.",
            "contains_special": "Must contain at least one special character.",
            "regex": "Value does not match the required format.",
            "email": "Please enter a valid email address.",
            "password": "Password does not meet the requirements.",
            "phone": "Please enter a valid phone number.",
            "url": "Please enter a valid URL.",
            "username": "Please enter a valid username.",
            "name": "Please enter a valid name.",
            "age": "Please enter a valid age.",
            "age_range": "Age must be between {0} and {1}.",
            "date": "Please enter a valid date.",
            "date_format": "Date must be in format {0}.",
            "otp": "Please enter a valid OTP.",
            "credit_card": "Please enter a valid credit card number.",
            "cvv": "Please enter a valid CVV.",
            "expiry_date": "Please enter a valid expiry date (MM/YY).",
            "expiry_past": "Card has expired.",
            "iban": "Please enter a valid IBAN.",
            "pan": "Please enter a valid PAN number.",
            "aadhaar": "Please enter a valid Aadhaar number.",
            "gst": "Please enter a valid GST number.",
            "ifsc": "Please enter a valid IFSC code.",
            "pin_code": "Please enter a valid PIN code.",
            "vehicle": "Please enter a valid vehicle number.",
            "passport": "Please enter a valid passport number."
        ],
        .french: [
            "required": "Ce champ est obligatoire.",
            "min_length": "Doit contenir au moins {0} caractères.",
            "max_length": "Doit contenir au maximum {0} caractères.",
            "exact_length": "Doit contenir exactement {0} caractères.",
            "contains_uppercase": "Doit contenir au moins une majuscule.",
            "contains_lowercase": "Doit contenir au moins une minuscule.",
            "contains_number": "Doit contenir au moins un chiffre.",
            "contains_special": "Doit contenir au moins un caractère spécial.",
            "regex": "La valeur ne correspond pas au format requis.",
            "email": "Veuillez saisir une adresse e-mail valide.",
            "password": "Le mot de passe ne répond pas aux exigences.",
            "phone": "Veuillez saisir un numéro de téléphone valide.",
            "url": "Veuillez saisir une URL valide.",
            "username": "Veuillez saisir un nom d'utilisateur valide.",
            "name": "Veuillez saisir un nom valide.",
            "age": "Veuillez saisir un âge valide.",
            "age_range": "L'âge doit être compris entre {0} et {1}.",
            "date": "Veuillez saisir une date valide.",
            "date_format": "La date doit être au format {0}.",
            "otp": "Veuillez saisir un OTP valide.",
            "credit_card": "Veuillez saisir un numéro de carte valide.",
            "cvv": "Veuillez saisir un CVV valide.",
            "expiry_date": "Veuillez saisir une date d'expiration valide (MM/AA).",
            "expiry_past": "La carte a expiré.",
            "iban": "Veuillez saisir un IBAN valide.",
            "pan": "Veuillez saisir un numéro PAN valide.",
            "aadhaar": "Veuillez saisir un numéro Aadhaar valide.",
            "gst": "Veuillez saisir un numéro GST valide.",
            "ifsc": "Veuillez saisir un code IFSC valide.",
            "pin_code": "Veuillez saisir un code PIN valide.",
            "vehicle": "Veuillez saisir un numéro de véhicule valide.",
            "passport": "Veuillez saisir un numéro de passeport valide."
        ],
        .german: [
            "required": "Dieses Feld ist erforderlich.",
            "min_length": "Muss mindestens {0} Zeichen lang sein.",
            "max_length": "Darf höchstens {0} Zeichen lang sein.",
            "exact_length": "Muss genau {0} Zeichen lang sein.",
            "contains_uppercase": "Muss mindestens einen Großbuchstaben enthalten.",
            "contains_lowercase": "Muss mindestens einen Kleinbuchstaben enthalten.",
            "contains_number": "Muss mindestens eine Zahl enthalten.",
            "contains_special": "Muss mindestens ein Sonderzeichen enthalten.",
            "regex": "Wert entspricht nicht dem erforderlichen Format.",
            "email": "Bitte geben Sie eine gültige E-Mail-Adresse ein.",
            "password": "Das Passwort erfüllt nicht die Anforderungen.",
            "phone": "Bitte geben Sie eine gültige Telefonnummer ein.",
            "url": "Bitte geben Sie eine gültige URL ein.",
            "username": "Bitte geben Sie einen gültigen Benutzernamen ein.",
            "name": "Bitte geben Sie einen gültigen Namen ein.",
            "age": "Bitte geben Sie ein gültiges Alter ein.",
            "age_range": "Das Alter muss zwischen {0} und {1} liegen.",
            "date": "Bitte geben Sie ein gültiges Datum ein.",
            "date_format": "Das Datum muss im Format {0} sein.",
            "otp": "Bitte geben Sie ein gültiges OTP ein.",
            "credit_card": "Bitte geben Sie eine gültige Kreditkartennummer ein.",
            "cvv": "Bitte geben Sie eine gültige CVV ein.",
            "expiry_date": "Bitte geben Sie ein gültiges Ablaufdatum ein (MM/JJ).",
            "expiry_past": "Die Karte ist abgelaufen.",
            "iban": "Bitte geben Sie eine gültige IBAN ein.",
            "pan": "Bitte geben Sie eine gültige PAN-Nummer ein.",
            "aadhaar": "Bitte geben Sie eine gültige Aadhaar-Nummer ein.",
            "gst": "Bitte geben Sie eine gültige GST-Nummer ein.",
            "ifsc": "Bitte geben Sie einen gültigen IFSC-Code ein.",
            "pin_code": "Bitte geben Sie eine gültige PIN ein.",
            "vehicle": "Bitte geben Sie eine gültige Fahrzeugnummer ein.",
            "passport": "Bitte geben Sie eine gültige Reisepassnummer ein."
        ],
        .spanish: [
            "required": "Este campo es obligatorio.",
            "min_length": "Debe tener al menos {0} caracteres.",
            "max_length": "Debe tener como máximo {0} caracteres.",
            "exact_length": "Debe tener exactamente {0} caracteres.",
            "contains_uppercase": "Debe contener al menos una letra mayúscula.",
            "contains_lowercase": "Debe contener al menos una letra minúscula.",
            "contains_number": "Debe contener al menos un número.",
            "contains_special": "Debe contener al menos un carácter especial.",
            "regex": "El valor no coincide con el formato requerido.",
            "email": "Por favor, introduce un correo electrónico válido.",
            "password": "La contraseña no cumple los requisitos.",
            "phone": "Por favor, introduce un número de teléfono válido.",
            "url": "Por favor, introduce una URL válida.",
            "username": "Por favor, introduce un nombre de usuario válido.",
            "name": "Por favor, introduce un nombre válido.",
            "age": "Por favor, introduce una edad válida.",
            "age_range": "La edad debe estar entre {0} y {1}.",
            "date": "Por favor, introduce una fecha válida.",
            "date_format": "La fecha debe estar en formato {0}.",
            "otp": "Por favor, introduce un OTP válido.",
            "credit_card": "Por favor, introduce un número de tarjeta válido.",
            "cvv": "Por favor, introduce un CVV válido.",
            "expiry_date": "Por favor, introduce una fecha de caducidad válida (MM/AA).",
            "expiry_past": "La tarjeta ha caducado.",
            "iban": "Por favor, introduce un IBAN válido.",
            "pan": "Por favor, introduce un número PAN válido.",
            "aadhaar": "Por favor, introduce un número Aadhaar válido.",
            "gst": "Por favor, introduce un número GST válido.",
            "ifsc": "Por favor, introduce un código IFSC válido.",
            "pin_code": "Por favor, introduce un código PIN válido.",
            "vehicle": "Por favor, introduce un número de vehículo válido.",
            "passport": "Por favor, introduce un número de pasaporte válido."
        ],
        .hindi: [
            "required": "यह फ़ील्ड आवश्यक है।",
            "min_length": "कम से कम {0} अक्षर होने चाहिए।",
            "max_length": "अधिकतम {0} अक्षर होने चाहिए।",
            "exact_length": "बिल्कुल {0} अक्षर होने चाहिए।",
            "contains_uppercase": "कम से कम एक बड़ा अक्षर होना चाहिए।",
            "contains_lowercase": "कम से कम एक छोटा अक्षर होना चाहिए।",
            "contains_number": "कम से कम एक अंक होना चाहिए।",
            "contains_special": "कम से कम एक विशेष वर्ण होना चाहिए।",
            "regex": "मान आवश्यक प्रारूप से मेल नहीं खाता।",
            "email": "कृपया एक वैध ईमेल पता दर्ज करें।",
            "password": "पासवर्ड आवश्यकताओं को पूरा नहीं करता।",
            "phone": "कृपया एक वैध फ़ोन नंबर दर्ज करें।",
            "url": "कृपया एक वैध URL दर्ज करें।",
            "username": "कृपया एक वैध उपयोगकर्ता नाम दर्ज करें।",
            "name": "कृपया एक वैध नाम दर्ज करें।",
            "age": "कृपया एक वैध आयु दर्ज करें।",
            "age_range": "आयु {0} और {1} के बीच होनी चाहिए।",
            "date": "कृपया एक वैध तिथि दर्ज करें।",
            "date_format": "तिथि {0} प्रारूप में होनी चाहिए।",
            "otp": "कृपया एक वैध OTP दर्ज करें।",
            "credit_card": "कृपया एक वैध क्रेडिट कार्ड नंबर दर्ज करें।",
            "cvv": "कृपया एक वैध CVV दर्ज करें।",
            "expiry_date": "कृपया एक वैध समाप्ति तिथि दर्ज करें (MM/YY)।",
            "expiry_past": "कार्ड की अवधि समाप्त हो गई है।",
            "iban": "कृपया एक वैध IBAN दर्ज करें।",
            "pan": "कृपया एक वैध PAN नंबर दर्ज करें।",
            "aadhaar": "कृपया एक वैध आधार नंबर दर्ज करें।",
            "gst": "कृपया एक वैध GST नंबर दर्ज करें।",
            "ifsc": "कृपया एक वैध IFSC कोड दर्ज करें।",
            "pin_code": "कृपया एक वैध पिन कोड दर्ज करें।",
            "vehicle": "कृपया एक वैध वाहन नंबर दर्ज करें।",
            "passport": "कृपया एक वैध पासपोर्ट नंबर दर्ज करें।"
        ]
    ]
}

/// Shortcut for localized messages.
func L10n(_ key: String, _ arguments: String...) -> String {
    ValidationLocalization.shared.message(for: key, arguments: arguments)
}
