public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardImageTextBlock: Hashable, Sendable, JSON.Coded {
        public var image: Amazon.`Selling Partner`.APlusContent.ImageComponent?
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var body: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?

        public init(
            image: Amazon.`Selling Partner`.APlusContent.ImageComponent? = nil,
            headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            body: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil
        ) {
            self.image = image
            self.headline = headline
            self.body = body
        }
    }
}
