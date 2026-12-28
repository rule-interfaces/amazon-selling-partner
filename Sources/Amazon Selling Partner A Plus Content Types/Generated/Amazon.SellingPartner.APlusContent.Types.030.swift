public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardHeaderImageTextModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?
        public var block: Amazon.SellingPartner.APlusContent.StandardImageTextBlock?

        public init(headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil, block: Amazon.SellingPartner.APlusContent.StandardImageTextBlock? = nil) {
            self.headline = headline
            self.block = block
        }
    }
}
