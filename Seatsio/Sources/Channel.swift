import Foundation

public struct Channel: Decodable {

    public let key: String
    public let name: String
    public let color: String
    public let index: Int?

    public init(key: String, name: String, color: String, index: Int? = nil) {
        self.key = key
        self.name = name
        self.color = color
        self.index = index
    }
}
