import Foundation

public struct PriceModifier: Decodable {

    public let key: String
    public let name: String
    public let color: String

    public init(key: String, name: String, color: String) {
        self.key = key
        self.name = name
        self.color = color
    }
}
