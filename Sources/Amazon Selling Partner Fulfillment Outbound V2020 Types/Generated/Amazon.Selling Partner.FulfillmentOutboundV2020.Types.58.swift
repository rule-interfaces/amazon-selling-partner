import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Feature: Hashable, Sendable, JSON.Coded {
        @Named("featureName")
        public var featureName: String
        @Named("featureDescription")
        public var featureDescription: String
        @Named("sellerEligible")
        public var sellerEligible: Bool?

        public init(featureName: String, featureDescription: String, sellerEligible: Bool? = nil) {
            self.featureName = featureName
            self.featureDescription = featureDescription
            self.sellerEligible = sellerEligible
        }
    }
}
