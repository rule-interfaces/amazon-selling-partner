public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandStoryMediaAssetModule: Hashable, Sendable, JSON.Coded {
        public var image: Amazon.SellingPartner.APlusContent.ImageComponent
        public var title: Amazon.SellingPartner.APlusContent.TextComponent?
        public var description: Amazon.SellingPartner.APlusContent.ParagraphComponent?

        public init(
            image: Amazon.SellingPartner.APlusContent.ImageComponent,
            title: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            description: Amazon.SellingPartner.APlusContent.ParagraphComponent? = nil
        ) {
            self.image = image
            self.title = title
            self.description = description
        }
    }
}
