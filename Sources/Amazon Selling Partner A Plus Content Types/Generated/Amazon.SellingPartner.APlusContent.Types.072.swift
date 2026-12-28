public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardTextBlock: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?
        public var body: Amazon.SellingPartner.APlusContent.ParagraphComponent?

        public init(headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil, body: Amazon.SellingPartner.APlusContent.ParagraphComponent? = nil) {
            self.headline = headline
            self.body = body
        }
    }
}
