public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardComparisonProductBlock: Hashable, Sendable, JSON.Coded {
        public var position: Int64
        public var image: Amazon.`Selling Partner`.APlusContent.ImageComponent?
        public var title: String?
        public var asin: String?
        public var highlight: Bool?
        public var metrics: [Amazon.`Selling Partner`.APlusContent.PlainTextItem]?

        public init(
            position: Int64,
            image: Amazon.`Selling Partner`.APlusContent.ImageComponent? = nil,
            title: String? = nil,
            asin: String? = nil,
            highlight: Bool? = nil,
            metrics: [Amazon.`Selling Partner`.APlusContent.PlainTextItem]? = nil
        ) {
            self.position = position
            self.image = image
            self.title = title
            self.asin = asin
            self.highlight = highlight
            self.metrics = metrics
        }
    }
}
