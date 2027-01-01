public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardImageCaptionBlock: Hashable, Sendable, JSON.Coded {
        public var image: Amazon.`Selling Partner`.APlusContent.ImageComponent?
        public var caption: Amazon.`Selling Partner`.APlusContent.TextComponent?

        public init(image: Amazon.`Selling Partner`.APlusContent.ImageComponent? = nil, caption: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil) {
            self.image = image
            self.caption = caption
        }
    }
}
