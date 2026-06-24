public struct ReportBySelectability: Codable {
    public struct ReportContents: Codable {
        public let count: Int
        public let byCategoryLabel: Dictionary<String, Int>
        public let byCategoryKey: Dictionary<String, Int>
    }
    public let selectable: ReportContents
    public let not_selectable: ReportContents
}
