import XCTest
@testable import Seatsio

final class StyleTests: XCTestCase {

    func testEncodesRoundCornersAndSquareButtons() throws {
        let json = try encode(Style(font: "Inter", cornerRadius: .round, buttonShape: .square))

        XCTAssertEqual(json, ["font": "Inter", "cornerRadius": "round", "buttonShape": "square"])
    }

    func testEncodesSquareCornersAndRoundButtons() throws {
        let json = try encode(Style(cornerRadius: .square, buttonShape: .round))

        XCTAssertEqual(json, ["cornerRadius": "square", "buttonShape": "round"])
    }

    private func encode(_ style: Style) throws -> [String: String]? {
        let data = try JSONEncoder().encode(style)
        return try JSONSerialization.jsonObject(with: data) as? [String: String]
    }
}
