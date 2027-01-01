public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageColumn: Hashable, Sendable, JSON.Coded {
        public var position: Int64
        public var image: Amazon.`Selling Partner`.APlusContent.ImageComponent
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?

        public init(
            position: Int64,
            image: Amazon.`Selling Partner`.APlusContent.ImageComponent,
            headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil
        ) {
            self.position = position
            self.image = image
            self.headline = headline
            self.description = description
        }
    }
}
