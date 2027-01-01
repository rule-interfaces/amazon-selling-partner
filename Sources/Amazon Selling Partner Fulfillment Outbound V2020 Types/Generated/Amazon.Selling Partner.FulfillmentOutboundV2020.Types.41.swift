import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFeatureInventoryResult: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("featureName")
        public var featureName: String
        @Named("nextToken")
        public var nextToken: String?
        @Named("featureSkus")
        public var featureSkus: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSku]?

        public init(marketplaceId: String, featureName: String, nextToken: String? = nil, featureSkus: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSku]? = nil) {
            self.marketplaceId = marketplaceId
            self.featureName = featureName
            self.nextToken = nextToken
            self.featureSkus = featureSkus
        }
    }
}
