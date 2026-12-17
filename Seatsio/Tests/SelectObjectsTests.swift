import XCTest
@testable import Seatsio

final class SelectObjectsTests: XCTestCase {

    private let objects = [
        SelectedObject("A-1", ticketType: "adult"),
        SelectedObject("GA", amount: 2),
    ]
    private let objectsForChart: NSArray = [
        ["label": "A-1", "ticketType": "adult"],
        ["label": "GA", "amount": 2],
    ]

    func testTrySelectObjectsSendsTheObjectsAsAnArray() throws {
        let received = try selectionReceivedByChart { chart in chart.trySelectObjects(self.objects) }

        XCTAssertEqual(received as? NSArray, objectsForChart)
    }

    func testDoSelectObjectsSendsTheObjectsAsAnArray() throws {
        let received = try selectionReceivedByChart { chart in chart.doSelectObjects(self.objects) }

        XCTAssertEqual(received as? NSArray, objectsForChart)
    }

    private func selectionReceivedByChart(when select: @escaping (SeatingChart) -> Void) throws -> Any {
        let selectionReceived = expectation(description: "chart received the selection")
        var selectionAsJson = ""
        let config = SeatingChartConfig().onChartRendered(select)

        let webView = StubbedChartWebView(config: config, chartMethods: """
            render() {
                setTimeout(() => this.config.onChartRendered(this))
                return this
            }
            trySelectObjects(selection) { window.bridge.call('selectionReceived', JSON.stringify(selection)) }
            doSelectObjects(selection) { window.bridge.call('selectionReceived', JSON.stringify(selection)) }
            """)
        webView.bridge.register("selectionReceived") { data, _ in
            selectionAsJson = data as! String
            selectionReceived.fulfill()
        }
        wait(for: [selectionReceived], timeout: 30)
        webView.cleanup()

        return try JSONSerialization.jsonObject(with: Data(selectionAsJson.utf8), options: .fragmentsAllowed)
    }
}
