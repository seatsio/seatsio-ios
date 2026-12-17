@testable import Seatsio
import WebKit

final class StubbedChartWebView: SeatsioWebView {

    private let chartMethods: String

    init(config: SeatsioConfig, chartMethods: String) {
        self.chartMethods = chartMethods
        super.init(frame: .zero, region: "eu", seatsioConfig: config)
    }

    required init?(coder: NSCoder) {
        fatalError("not implemented")
    }

    override func loadHTMLString(_ string: String, baseURL: URL?) -> WKNavigation? {
        let html = string.replacingOccurrences(
            of: "<script src=\"https://cdn-eu.seatsio.net/chart.js\" type=\"text/javascript\"></script>",
            with: """
                  <script>
                      window.seatsio = {
                          SeatingChart: class {
                              constructor(config) { this.config = config }
                              \(chartMethods)
                          }
                      }
                  </script>
                  """
        )
        return super.loadHTMLString(html, baseURL: baseURL)
    }
}
