public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardHeaderImageTextModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var block: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock?

        public init(headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil, block: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock? = nil) {
            self.headline = headline
            self.block = block
        }
    }
}
