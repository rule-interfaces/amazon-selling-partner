public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardTextBlock: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var body: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?

        public init(headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil, body: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil) {
            self.headline = headline
            self.body = body
        }
    }
}
