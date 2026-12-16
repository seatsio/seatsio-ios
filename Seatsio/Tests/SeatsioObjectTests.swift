import XCTest
@testable import Seatsio

final class SeatsioObjectTests: XCTestCase {

    private func decodeObject(with properties: String) -> SeatsioObject {
        decodeSeatsioObject("""
        {"objectType": "Seat", "label": "A-1", "id": "A-1", "labels": {"own": "1", "parent": "A", "displayedLabel": "1"}, \(properties)}
        """)
    }

    func testChannel() {
        let object = decodeObject(with: """
        "channel": {"name": "VIP", "key": "vipKey", "color": "#E9B64D", "index": 3}
        """)

        XCTAssertEqual(object.channel?.name, "VIP")
        XCTAssertEqual(object.channel?.key, "vipKey")
        XCTAssertEqual(object.channel?.color, "#E9B64D")
        XCTAssertEqual(object.channel?.index, 3)
    }

    func testChannelWithoutIndex() {
        let object = decodeObject(with: """
        "channel": {"name": "VIP", "key": "vipKey", "color": "#E9B64D"}
        """)

        XCTAssertEqual(object.channel?.key, "vipKey")
        XCTAssertNil(object.channel?.index)
    }

    func testPriceModifier() {
        let object = decodeObject(with: """
        "priceModifier": {"key": "aisle", "name": "Aisle", "color": "#00AAFF"}
        """)

        XCTAssertEqual(object.priceModifier?.key, "aisle")
        XCTAssertEqual(object.priceModifier?.name, "Aisle")
        XCTAssertEqual(object.priceModifier?.color, "#00AAFF")
    }

    func testDataPerEvent() {
        let object = decodeObject(with: """
        "dataPerEvent": {"event1": {"status": "booked", "extraData": {"userId": "123"}}, "event2": {"status": "free"}}
        """)

        XCTAssertEqual(object.dataPerEvent?["event1"]["status"].string, "booked")
        XCTAssertEqual(object.dataPerEvent?["event1"]["extraData"]["userId"].string, "123")
        XCTAssertEqual(object.dataPerEvent?["event2"]["status"].string, "free")
    }

    func testEntranceAndZone() {
        let object = decodeObject(with: """
        "entrance": "Gate 1", "zone": "Finish line"
        """)

        XCTAssertEqual(object.entrance, "Gate 1")
        XCTAssertEqual(object.zone, "Finish line")
    }

    func testNullEntranceAndZone() {
        let object = decodeObject(with: """
        "entrance": null, "zone": null
        """)

        XCTAssertNil(object.entrance)
        XCTAssertNil(object.zone)
    }

    func testSeasonStatusOverriddenQuantity() {
        let object = decodeObject(with: """
        "seasonStatusOverriddenQuantity": 2
        """)

        XCTAssertEqual(object.seasonStatusOverriddenQuantity, 2)
    }

    func testViewFromSeatUrl() {
        let object = decodeObject(with: """
        "viewFromSeatUrl": "https://example.com/view.jpg"
        """)

        XCTAssertEqual(object.viewFromSeatUrl, "https://example.com/view.jpg")
    }

    func testAreaTypeAndLabelShown() {
        let object = decodeObject(with: """
        "areaType": "variableOccupancy", "labelShown": false
        """)

        XCTAssertEqual(object.areaType, "variableOccupancy")
        XCTAssertEqual(object.labelShown, false)
    }

    func testTableType() {
        let object = decodeObject(with: """
        "tableType": "bookByTable"
        """)

        XCTAssertEqual(object.tableType, "bookByTable")
    }

    func testPropertiesAreNilWhenAbsent() {
        let object = decodeObject(with: """
        "status": "free"
        """)

        XCTAssertNil(object.channel)
        XCTAssertNil(object.priceModifier)
        XCTAssertNil(object.dataPerEvent)
        XCTAssertNil(object.areaType)
        XCTAssertNil(object.tableType)
    }
}
