public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardFourImageTextQuadrantModule: Hashable, Sendable, JSON.Coded {
        public var block1: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock
        public var block2: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock
        public var block3: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock
        public var block4: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock

        @inline(never)
        public init(
            block1: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock,
            block2: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock,
            block3: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock,
            block4: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock
        ) {
            self.block1 = block1
            self.block2 = block2
            self.block3 = block3
            self.block4 = block4
        }
    }
}
