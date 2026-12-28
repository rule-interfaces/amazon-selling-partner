public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAllFulfillmentOrdersResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.FulfillmentOutboundV2020.ListAllFulfillmentOrdersResult?
        public var errors: [Amazon.SellingPartner.FulfillmentOutboundV2020.Error]?

        public init(payload: Amazon.SellingPartner.FulfillmentOutboundV2020.ListAllFulfillmentOrdersResult? = nil, errors: [Amazon.SellingPartner.FulfillmentOutboundV2020.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
