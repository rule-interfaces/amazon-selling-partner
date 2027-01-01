public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardTextModule: Hashable, Sendable, JSON.Coded {
        public var body: Amazon.`Selling Partner`.APlusContent.ParagraphComponent
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?

        public init(body: Amazon.`Selling Partner`.APlusContent.ParagraphComponent, headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil) {
            self.body = body
            self.headline = headline
        }
    }
}
