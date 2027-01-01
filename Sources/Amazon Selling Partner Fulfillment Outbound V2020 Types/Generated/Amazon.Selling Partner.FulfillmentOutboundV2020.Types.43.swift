public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFeaturesResult: Hashable, Sendable, JSON.Coded {
        public var features: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.Feature]

        public init(features: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.Feature]) {
            self.features = features
        }
    }
}
