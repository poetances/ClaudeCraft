import UIKit

extension UIColor {
    // MARK: - Theme Colors

    /// Primary color
    static let themePrimary = UIColor(hex: "#007AFF", alpha: 1.0)

    /// Secondary color
    static let themeSecondary = UIColor(hex: "#5856D6", alpha: 1.0)

    /// Background color
    static let themeBackground = UIColor.systemBackground

    /// Text primary color
    static let themeTextPrimary = UIColor.label

    /// Text secondary color
    static let themeTextSecondary = UIColor.secondaryLabel

    /// Separator color
    static let themeSeparator = UIColor.separator

    /// Error color
    static let themeError = UIColor.systemRed

    /// Success color
    static let themeSuccess = UIColor.systemGreen

    // MARK: - Hex Initializer

    convenience init(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")

        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)

        let red = CGFloat((rgb & 0xFF0000) >> 16) / 255.0
        let green = CGFloat((rgb & 0x00FF00) >> 8) / 255.0
        let blue = CGFloat(rgb & 0x0000FF) / 255.0

        self.init(red: red, green: green, blue: blue, alpha: 1.0)
    }

    convenience init(hex: String, alpha: CGFloat) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")

        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)

        let red = CGFloat((rgb & 0xFF0000) >> 16) / 255.0
        let green = CGFloat((rgb & 0x00FF00) >> 8) / 255.0
        let blue = CGFloat(rgb & 0x0000FF) / 255.0

        self.init(red: red, green: green, blue: blue, alpha: alpha)
    }
}
