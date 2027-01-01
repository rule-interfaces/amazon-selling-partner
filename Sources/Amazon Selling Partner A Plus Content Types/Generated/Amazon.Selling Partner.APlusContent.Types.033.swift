public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardMultipleImageTextModule: Hashable, Sendable, JSON.Coded {
        public var blocks: [Amazon.`Selling Partner`.APlusContent.StandardImageTextCaptionBlock]?

        public init(blocks: [Amazon.`Selling Partner`.APlusContent.StandardImageTextCaptionBlock]? = nil) {
            self.blocks = blocks
        }
    }
}
