public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardImageCaptionBlock: Hashable, Sendable, JSON.Coded {
        public var image: Amazon.SellingPartner.APlusContent.ImageComponent?
        public var caption: Amazon.SellingPartner.APlusContent.TextComponent?

        public init(image: Amazon.SellingPartner.APlusContent.ImageComponent? = nil, caption: Amazon.SellingPartner.APlusContent.TextComponent? = nil) {
            self.image = image
            self.caption = caption
        }
    }
}
