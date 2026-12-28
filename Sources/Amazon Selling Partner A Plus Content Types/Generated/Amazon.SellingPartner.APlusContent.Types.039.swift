public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardTextModule: Hashable, Sendable, JSON.Coded {
        public var body: Amazon.SellingPartner.APlusContent.ParagraphComponent
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?

        public init(body: Amazon.SellingPartner.APlusContent.ParagraphComponent, headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil) {
            self.body = body
            self.headline = headline
        }
    }
}
