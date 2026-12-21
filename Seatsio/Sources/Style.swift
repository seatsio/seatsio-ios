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
    public let cornerRadius: CornerRadius?
    public let buttonShape: ButtonShape?

    public init(font: String? = nil, cornerRadius: CornerRadius? = nil, buttonShape: ButtonShape? = nil) {
        self.font = font
        self.cornerRadius = cornerRadius
        self.buttonShape = buttonShape
    }
}
