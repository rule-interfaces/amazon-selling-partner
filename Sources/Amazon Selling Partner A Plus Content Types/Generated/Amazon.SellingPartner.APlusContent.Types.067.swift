public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardComparisonProductBlock: Hashable, Sendable, JSON.Coded {
        public var position: Int64
        public var image: Amazon.SellingPartner.APlusContent.ImageComponent?
        public var title: String?
        public var asin: String?
        public var highlight: Bool?
        public var metrics: [Amazon.SellingPartner.APlusContent.PlainTextItem]?

        public init(
            position: Int64,
            image: Amazon.SellingPartner.APlusContent.ImageComponent? = nil,
            title: String? = nil,
            asin: String? = nil,
            highlight: Bool? = nil,
            metrics: [Amazon.SellingPartner.APlusContent.PlainTextItem]? = nil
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
