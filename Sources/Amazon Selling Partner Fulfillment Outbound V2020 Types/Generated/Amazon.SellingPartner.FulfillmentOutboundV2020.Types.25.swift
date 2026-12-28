public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFeatureSkuResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.FulfillmentOutboundV2020.GetFeatureSkuResult?
        public var errors: [Amazon.SellingPartner.FulfillmentOutboundV2020.Error]?

        public init(payload: Amazon.SellingPartner.FulfillmentOutboundV2020.GetFeatureSkuResult? = nil, errors: [Amazon.SellingPartner.FulfillmentOutboundV2020.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
