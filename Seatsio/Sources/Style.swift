import Foundation

public class Style: Encodable {

    public enum CornerRadius: String, Encodable {
        case round
        case square
    }

    public enum ButtonShape: String, Encodable {
        case round
        case square
    }

    public let font: String?
    public let fontWeight: String?
    public let borderRadius: String?
    public let border: String?
    public let padding: String?
    public let buttonFace: String?
    public let cornerRadius: CornerRadius?
    public let buttonShape: ButtonShape?

    public init(font: String? = nil, fontWeight: String? = nil, borderRadius: String? = nil, border: String? = nil, padding: String? = nil, buttonFace: String? = nil, cornerRadius: CornerRadius? = nil, buttonShape: ButtonShape? = nil) {
        self.font = font
        self.fontWeight = fontWeight
        self.borderRadius = borderRadius
        self.border = border
        self.padding = padding
        self.buttonFace = buttonFace
        self.cornerRadius = cornerRadius
        self.buttonShape = buttonShape
    }
}
