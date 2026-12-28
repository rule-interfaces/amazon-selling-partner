public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardHeaderTextListBlock: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?
        public var block: Amazon.SellingPartner.APlusContent.StandardTextListBlock?

        public init(headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil, block: Amazon.SellingPartner.APlusContent.StandardTextListBlock? = nil) {
            self.headline = headline
            self.block = block
        }
    }
}
