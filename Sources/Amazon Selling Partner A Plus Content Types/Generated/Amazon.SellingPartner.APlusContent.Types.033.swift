public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardMultipleImageTextModule: Hashable, Sendable, JSON.Coded {
        public var blocks: [Amazon.SellingPartner.APlusContent.StandardImageTextCaptionBlock]?

        public init(blocks: [Amazon.SellingPartner.APlusContent.StandardImageTextCaptionBlock]? = nil) {
            self.blocks = blocks
        }
    }
}
