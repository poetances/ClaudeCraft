import UIKit

extension UIFont {
    // MARK: - Theme Fonts

    /// Large title font
    static let themeLargeTitle = UIFont.systemFont(ofSize: 34, weight: .bold)

    /// Title 1 font
    static let themeTitle1 = UIFont.systemFont(ofSize: 28, weight: .bold)

    /// Title 2 font
    static let themeTitle2 = UIFont.systemFont(ofSize: 22, weight: .bold)

    /// Title 3 font
    static let themeTitle3 = UIFont.systemFont(ofSize: 20, weight: .semibold)

    /// Headline font
    static let themeHeadline = UIFont.systemFont(ofSize: 17, weight: .semibold)

    /// Body font
    static let themeBody = UIFont.systemFont(ofSize: 17, weight: .regular)

    /// Callout font
    static let themeCallout = UIFont.systemFont(ofSize: 16, weight: .regular)

    /// Subheadline font
    static let themeSubheadline = UIFont.systemFont(ofSize: 15, weight: .regular)

    /// Footnote font
    static let themeFootnote = UIFont.systemFont(ofSize: 13, weight: .regular)

    /// Caption 1 font
    static let themeCaption1 = UIFont.systemFont(ofSize: 12, weight: .regular)

    /// Caption 2 font
    static let themeCaption2 = UIFont.systemFont(ofSize: 11, weight: .regular)

    // MARK: - Custom Font

    /// Create custom font with size and weight
    static func custom(size: CGFloat, weight: Weight = .regular) -> UIFont {
        return UIFont.systemFont(ofSize: size, weight: weight)
    }
}
