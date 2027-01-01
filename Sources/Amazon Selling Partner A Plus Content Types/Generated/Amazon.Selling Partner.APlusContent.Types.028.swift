public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardFourImageTextModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var block1: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock?
        public var block2: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock?
        public var block3: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock?
        public var block4: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock?

        @inline(never)
        public init(
            headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            block1: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock? = nil,
            block2: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock? = nil,
            block3: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock? = nil,
            block4: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock? = nil
        ) {
            self.headline = headline
            self.block1 = block1
            self.block2 = block2
            self.block3 = block3
            self.block4 = block4
        }
    }
}
