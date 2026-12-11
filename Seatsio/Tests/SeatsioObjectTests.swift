import XCTest
@testable import Seatsio

final class SeatsioObjectTests: XCTestCase {

    func testDecodesSeatAttributes() throws {
        let json = """
        {
            "objectType": "Seat",
            "label": "A-1",
            "labels": {"own": "1", "parent": "A", "displayedLabel": "A-1"},
            "id": "A-1",
            "accessible": true,
            "companionSeat": true,
            "restrictedView": true,
            "plusSize": true,
            "liftUpArmrests": true,
            "semiAmbulatorySeat": true,
            "hearingImpaired": true,
            "signLanguageInterpretation": true,
            "cartServices": true,
            "vertigo": true,
            "limitedLegroom": true,
            "aisleSeat": true
        }
        """.data(using: .utf8)!

        let decoded = try JSONDecoder().decode(SeatsioObject.self, from: json)

        XCTAssertEqual(decoded.accessible, true)
        XCTAssertEqual(decoded.companionSeat, true)
        XCTAssertEqual(decoded.restrictedView, true)
        XCTAssertEqual(decoded.plusSize, true)
        XCTAssertEqual(decoded.liftUpArmrests, true)
        XCTAssertEqual(decoded.semiAmbulatorySeat, true)
        XCTAssertEqual(decoded.hearingImpaired, true)
        XCTAssertEqual(decoded.signLanguageInterpretation, true)
        XCTAssertEqual(decoded.cartServices, true)
        XCTAssertEqual(decoded.vertigo, true)
        XCTAssertEqual(decoded.limitedLegroom, true)
        XCTAssertEqual(decoded.aisleSeat, true)
    }

    func testSeatAttributesAreNilWhenAbsent() throws {
        let json = """
        {
            "objectType": "Seat",
            "label": "A-1",
            "labels": {"own": "1", "displayedLabel": "A-1"},
            "id": "A-1"
        }
        """.data(using: .utf8)!

        let decoded = try JSONDecoder().decode(SeatsioObject.self, from: json)

        XCTAssertNil(decoded.plusSize)
        XCTAssertNil(decoded.liftUpArmrests)
        XCTAssertNil(decoded.aisleSeat)
    }
}
