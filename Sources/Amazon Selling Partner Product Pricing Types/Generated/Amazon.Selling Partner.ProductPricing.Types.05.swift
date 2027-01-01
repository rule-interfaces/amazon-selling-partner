import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segment: Hashable, Sendable, JSON.Coded {
        @Named("segmentDetails")
        public var segmentDetails: Amazon.`Selling Partner`.ProductPricing.SegmentDetails?

        public init(segmentDetails: Amazon.`Selling Partner`.ProductPricing.SegmentDetails? = nil) {
            self.segmentDetails = segmentDetails
        }
    }
}
