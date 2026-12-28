public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageCropSpecification: Hashable, Sendable, JSON.Coded {
        public var size: Amazon.SellingPartner.APlusContent.ImageDimensions
        public var offset: Amazon.SellingPartner.APlusContent.ImageOffsets?

        public init(size: Amazon.SellingPartner.APlusContent.ImageDimensions, offset: Amazon.SellingPartner.APlusContent.ImageOffsets? = nil) {
            self.size = size
            self.offset = offset
        }
    }
}
