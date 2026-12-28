public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardImageTextCaptionBlock: Hashable, Sendable, JSON.Coded {
        public var block: Amazon.SellingPartner.APlusContent.StandardImageTextBlock?
        public var caption: Amazon.SellingPartner.APlusContent.TextComponent?

        public init(block: Amazon.SellingPartner.APlusContent.StandardImageTextBlock? = nil, caption: Amazon.SellingPartner.APlusContent.TextComponent? = nil) {
            self.block = block
            self.caption = caption
        }
    }
}
