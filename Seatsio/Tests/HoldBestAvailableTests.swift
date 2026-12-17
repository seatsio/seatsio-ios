import WebKit
import XCTest
@testable import Seatsio

final class HoldBestAvailableTests: XCTestCase, WKNavigationDelegate {

    private var pageLoaded: XCTestExpectation!

    func testCallsErrorCallbackWhenHoldFails() {
        let webView = loadPageWhereHoldFails()
        let errorCallbackCalled = expectation(description: "error callback called")

        SeatingChart(webView).holdBestAvailable(
            BestAvailableForHolding(number: 2),
            { _ in XCTFail("success callback called") },
            { message in
                XCTAssertEqual(message, "Failed to hold best available seats")
                errorCallbackCalled.fulfill()
            }
        )

        wait(for: [errorCallbackCalled], timeout: 30)
    }

    func testCallsOnHoldFailedWithoutTicketTypesWhenHoldFails() {
        let onHoldFailedCalled = expectation(description: "onHoldFailed called")
        let errorCallbackCalled = expectation(description: "error callback called")
        let config = SeatingChartConfig().onHoldFailed { objects, ticketTypes in
            XCTAssertTrue(objects.isEmpty)
            XCTAssertNil(ticketTypes)
            onHoldFailedCalled.fulfill()
        }
        let webView = loadPageWhereHoldFails(config: config)

        SeatingChart(webView).holdBestAvailable(
            BestAvailableForHolding(number: 2),
            { _ in XCTFail("success callback called") },
            { _ in errorCallbackCalled.fulfill() }
        )

        wait(for: [onHoldFailedCalled, errorCallbackCalled], timeout: 30, enforceOrder: true)
    }

    private func loadPageWhereHoldFails(config: SeatingChartConfig = SeatingChartConfig()) -> SeatsioWebView {
        let webView = SeatsioWebView(frame: .zero, region: "eu", seatsioConfig: config)
        pageLoaded = expectation(description: "page loaded")
        webView.navigationDelegate = self
        webView.loadHTMLString("""
            <script>
                window.bridge.register("holdBestAvailable", (data, callback) => {
                    window.bridge.call("onHoldFailed", [JSON.stringify([]), JSON.stringify(undefined)])
                    callback(null)
                })
            </script>
            """, baseURL: nil)
        wait(for: [pageLoaded], timeout: 30)
        return webView
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        pageLoaded.fulfill()
    }
}
