public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumTextModule: Hashable, Sendable, JSON.Coded {
        public var description: Amazon.SellingPartner.APlusContent.ParagraphComponent
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?

        public init(description: Amazon.SellingPartner.APlusContent.ParagraphComponent, headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil) {
            self.description = description
            self.headline = headline
        }
    }
}
