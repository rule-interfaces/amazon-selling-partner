import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerSegmentDetails: Hashable, Sendable, JSON.Coded {
        @Named("brandSegmentDetails")
        public var brandSegmentDetails: Amazon.SellingPartner.Promotions.BrandSegmentDetails?

        public init(brandSegmentDetails: Amazon.SellingPartner.Promotions.BrandSegmentDetails? = nil) {
            self.brandSegmentDetails = brandSegmentDetails
        }
    }
}
