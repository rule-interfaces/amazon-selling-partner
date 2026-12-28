public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardImageTextBlock: Hashable, Sendable, JSON.Coded {
        public var image: Amazon.SellingPartner.APlusContent.ImageComponent?
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?
        public var body: Amazon.SellingPartner.APlusContent.ParagraphComponent?

        public init(
            image: Amazon.SellingPartner.APlusContent.ImageComponent? = nil,
            headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            body: Amazon.SellingPartner.APlusContent.ParagraphComponent? = nil
        ) {
            self.image = image
            self.headline = headline
            self.body = body
        }
    }
}
