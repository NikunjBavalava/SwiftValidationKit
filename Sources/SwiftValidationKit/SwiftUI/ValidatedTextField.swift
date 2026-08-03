import Foundation

#if canImport(SwiftUI)
import SwiftUI

/// A SwiftUI text field that validates input and displays an error message.
@available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
public struct ValidatedTextField: View {
    private let title: String
    @Binding private var text: String
    private let validator: (String) -> ValidationResult
    private let validateOnChange: Bool

    @State private var errorMessage: String?
    @FocusState private var isFocused: Bool

    /// Creates a validated text field.
    ///
    /// - Parameters:
    ///   - title: Placeholder / label.
    ///   - text: Binding to the text value.
    ///   - validateOnChange: When `true`, validates on every keystroke; otherwise on submit/blur.
    ///   - validator: Closure that returns a `ValidationResult`.
    public init(
        _ title: String,
        text: Binding<String>,
        validateOnChange: Bool = false,
        validator: @escaping (String) -> ValidationResult
    ) {
        self.title = title
        self._text = text
        self.validateOnChange = validateOnChange
        self.validator = validator
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            TextField(title, text: $text)
                .focused($isFocused)
                .onChange(of: text) { newValue in
                    if validateOnChange {
                        apply(validator(newValue))
                    }
                }
                .onChange(of: isFocused) { focused in
                    if !focused {
                        apply(validator(text))
                    }
                }
                .onSubmit {
                    apply(validator(text))
                }

            if let errorMessage {
                Text(errorMessage)
                    .font(.caption)
                    .foregroundStyle(.red)
            }
        }
    }

    private func apply(_ result: ValidationResult) {
        errorMessage = result.isValid ? nil : result.message
    }
}

/// Convenience view modifier for attaching validation to any text-bound view.
@available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
public struct ValidationModifier: ViewModifier {
    @Binding var text: String
    let validator: (String) -> ValidationResult
    @State private var message: String?

    public func body(content: Content) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            content
                .onChange(of: text) { newValue in
                    let result = validator(newValue)
                    message = result.isValid ? nil : result.message
                }
            if let message {
                Text(message)
                    .font(.caption)
                    .foregroundStyle(.red)
            }
        }
    }
}

@available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
extension View {
    /// Attaches live validation feedback below the view.
    public func validated(
        text: Binding<String>,
        validator: @escaping (String) -> ValidationResult
    ) -> some View {
        modifier(ValidationModifier(text: text, validator: validator))
    }
}
#endif
