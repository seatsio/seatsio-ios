import XCTest
@testable import Seatsio

final class OnSelectedObjectUnavailableTests: XCTestCase {

    func testFiresWhenASelectedObjectBecomesUnavailable() {
        let callbackFired = expectation(description: "onSelectedObjectUnavailable fired")
        var receivedObject: SeatsioObject?
        let config = SeatingChartConfig().onSelectedObjectUnavailable { object in
            receivedObject = object
            callbackFired.fulfill()
        }

        let webView = StubbedChartWebView(config: config, chartMethods: """
            render() {
                this.config.onSelectedObjectUnavailable({
                    objectType: 'Seat',
                    id: 'A-1',
                    label: 'A-1',
                    labels: { own: '1', parent: 'A', displayedLabel: 'A-1' }
                })
                return this
            }
            """)
        wait(for: [callbackFired], timeout: 30)
        webView.cleanup()

        XCTAssertEqual(receivedObject?.label, "A-1")
    }
}
