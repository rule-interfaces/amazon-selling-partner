public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardHeaderTextListBlock: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var block: Amazon.`Selling Partner`.APlusContent.StandardTextListBlock?

        public init(headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil, block: Amazon.`Selling Partner`.APlusContent.StandardTextListBlock? = nil) {
            self.headline = headline
            self.block = block
        }
    }
}
