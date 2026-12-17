import XCTest
@testable import Seatsio

final class OnFloorChangedTests: XCTestCase {

    func testPassesNilWhenTheUserGoesBackToAllFloors() {
        XCTAssertNil(floorReceivedWhenChartSends("undefined"))
    }

    func testPassesTheFloorTheUserGoesTo() {
        let floor = floorReceivedWhenChartSends("{ name: 'Balcony', displayName: 'Balcony', categories: [] }")

        XCTAssertEqual(floor?.name, "Balcony")
    }

    private func floorReceivedWhenChartSends(_ floorAsJs: String) -> Floor? {
        let callbackFired = expectation(description: "onFloorChanged fired")
        var receivedFloor: Floor?
        let config = SeatingChartConfig().onFloorChanged { floor in
            receivedFloor = floor
            callbackFired.fulfill()
        }

        let webView = StubbedChartWebView(config: config, chartMethods: """
            render() {
                this.config.onFloorChanged(\(floorAsJs))
                return this
            }
            """)
        wait(for: [callbackFired], timeout: 30)
        webView.cleanup()

        return receivedFloor
    }
}
