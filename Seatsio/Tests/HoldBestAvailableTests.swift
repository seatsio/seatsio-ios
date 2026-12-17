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

    private func loadPageWhereHoldFails() -> SeatsioWebView {
        let webView = SeatsioWebView(frame: .zero, region: "eu", seatsioConfig: SeatingChartConfig())
        pageLoaded = expectation(description: "page loaded")
        webView.navigationDelegate = self
        webView.loadHTMLString("""
            <script>
                window.bridge.register("holdBestAvailable", (data, callback) => callback(null))
            </script>
            """, baseURL: nil)
        wait(for: [pageLoaded], timeout: 30)
        return webView
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        pageLoaded.fulfill()
    }
}
