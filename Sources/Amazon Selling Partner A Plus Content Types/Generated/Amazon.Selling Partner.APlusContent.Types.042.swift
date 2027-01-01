public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PremiumTextModule: Hashable, Sendable, JSON.Coded {
        public var description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?

        public init(description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent, headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil) {
            self.description = description
            self.headline = headline
        }
    }
}
