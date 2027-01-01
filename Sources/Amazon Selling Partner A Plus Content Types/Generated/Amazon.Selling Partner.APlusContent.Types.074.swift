public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardImageTextCaptionBlock: Hashable, Sendable, JSON.Coded {
        public var block: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock?
        public var caption: Amazon.`Selling Partner`.APlusContent.TextComponent?

        public init(block: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock? = nil, caption: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil) {
            self.block = block
            self.caption = caption
        }
    }
}
