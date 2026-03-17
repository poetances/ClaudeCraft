import Foundation

extension String {
    // MARK: - Validation

    /// Check if string is empty after trimming
    var isBlank: Bool {
        trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    /// Check if string is valid email
    var isValidEmail: Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let predicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return predicate.evaluate(with: self)
    }

    /// Check if string is valid URL
    var isValidURL: Bool {
        guard let url = URL(string: self) else { return false }
        return url.scheme != nil && url.host != nil
    }

    // MARK: - Manipulation

    /// Trim whitespace and newline
    var trimmed: String {
        trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// Get localized string
    var localized: String {
        NSLocalizedString(self, comment: "")
    }

    /// Get localized string with parameters
    func localized(with parameters: [String: String] = [:]) -> String {
        var string = localized
        for (key, value) in parameters {
            string = string.replacingOccurrences(of: "{\(key)}", with: value)
        }
        return string
    }

    // MARK: - Subscript

    /// Get character at index
    subscript(index: Int) -> Character {
        self[self.index(startIndex, offsetBy: index)]
    }

    /// Get substring with range
    subscript(range: Range<Int>) -> String {
        let startIndex = self.index(self.startIndex, offsetBy: range.lowerBound)
        let endIndex = self.index(self.startIndex, offsetBy: range.upperBound)
        return String(self[startIndex..<endIndex])
    }

    // MARK: - Encoding

    /// URL encoded string
    var urlEncoded: String? {
        addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
    }

    /// Base64 encoded string
    var base64Encoded: String? {
        data(using: .utf8)?.base64EncodedString()
    }

    /// Base64 decoded string
    var base64Decoded: String? {
        guard let data = Data(base64Encoded: self) else { return nil }
        return String(data: data, encoding: .utf8)
    }
}
