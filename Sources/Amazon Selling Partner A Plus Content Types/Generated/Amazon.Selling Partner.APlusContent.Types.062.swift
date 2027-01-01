public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandStoryMediaAssetModule: Hashable, Sendable, JSON.Coded {
        public var image: Amazon.`Selling Partner`.APlusContent.ImageComponent
        public var title: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent?

        public init(
            image: Amazon.`Selling Partner`.APlusContent.ImageComponent,
            title: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            description: Amazon.`Selling Partner`.APlusContent.ParagraphComponent? = nil
        ) {
            self.image = image
            self.title = title
            self.description = description
        }
    }
}
