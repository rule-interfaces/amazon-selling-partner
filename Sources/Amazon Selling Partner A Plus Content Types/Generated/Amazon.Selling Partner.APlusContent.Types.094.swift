public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageCropSpecification: Hashable, Sendable, JSON.Coded {
        public var size: Amazon.`Selling Partner`.APlusContent.ImageDimensions
        public var offset: Amazon.`Selling Partner`.APlusContent.ImageOffsets?

        public init(size: Amazon.`Selling Partner`.APlusContent.ImageDimensions, offset: Amazon.`Selling Partner`.APlusContent.ImageOffsets? = nil) {
            self.size = size
            self.offset = offset
        }
    }
}
