import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerSegmentDetails: Hashable, Sendable, JSON.Coded {
        @Named("brandSegmentDetails")
        public var brandSegmentDetails: Amazon.`Selling Partner`.Promotions.BrandSegmentDetails?

        public init(brandSegmentDetails: Amazon.`Selling Partner`.Promotions.BrandSegmentDetails? = nil) {
            self.brandSegmentDetails = brandSegmentDetails
        }
    }
}
