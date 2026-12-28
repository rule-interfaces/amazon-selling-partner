public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardThreeImageTextModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?
        public var block1: Amazon.SellingPartner.APlusContent.StandardImageTextBlock?
        public var block2: Amazon.SellingPartner.APlusContent.StandardImageTextBlock?
        public var block3: Amazon.SellingPartner.APlusContent.StandardImageTextBlock?

        public init(
            headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            block1: Amazon.SellingPartner.APlusContent.StandardImageTextBlock? = nil,
            block2: Amazon.SellingPartner.APlusContent.StandardImageTextBlock? = nil,
            block3: Amazon.SellingPartner.APlusContent.StandardImageTextBlock? = nil
        ) {
            self.headline = headline
            self.block1 = block1
            self.block2 = block2
            self.block3 = block3
        }
    }
}
