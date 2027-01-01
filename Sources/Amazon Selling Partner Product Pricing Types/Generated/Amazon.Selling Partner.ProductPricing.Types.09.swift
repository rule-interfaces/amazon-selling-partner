import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentDetails: Hashable, Sendable, JSON.Coded {
        @Named("glanceViewWeightPercentage")
        public var glanceViewWeightPercentage: Double?
        @Named("sampleLocation")
        public var sampleLocation: Amazon.`Selling Partner`.ProductPricing.SampleLocation?

        public init(glanceViewWeightPercentage: Double? = nil, sampleLocation: Amazon.`Selling Partner`.ProductPricing.SampleLocation? = nil) {
            self.glanceViewWeightPercentage = glanceViewWeightPercentage
            self.sampleLocation = sampleLocation
        }
    }
}
