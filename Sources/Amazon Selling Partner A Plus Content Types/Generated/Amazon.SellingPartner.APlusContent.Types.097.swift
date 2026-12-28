public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageColumn: Hashable, Sendable, JSON.Coded {
        public var position: Int64
        public var image: Amazon.SellingPartner.APlusContent.ImageComponent
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?
        public var description: Amazon.SellingPartner.APlusContent.ParagraphComponent?

        public init(
            position: Int64,
            image: Amazon.SellingPartner.APlusContent.ImageComponent,
            headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            description: Amazon.SellingPartner.APlusContent.ParagraphComponent? = nil
        ) {
            self.position = position
            self.image = image
            self.headline = headline
            self.description = description
        }
    }
}
