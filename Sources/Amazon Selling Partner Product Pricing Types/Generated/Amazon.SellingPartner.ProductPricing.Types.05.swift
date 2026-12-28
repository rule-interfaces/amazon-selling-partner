import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segment: Hashable, Sendable, JSON.Coded {
        @Named("segmentDetails")
        public var segmentDetails: Amazon.SellingPartner.ProductPricing.SegmentDetails?

        public init(segmentDetails: Amazon.SellingPartner.ProductPricing.SegmentDetails? = nil) {
            self.segmentDetails = segmentDetails
        }
    }
}
