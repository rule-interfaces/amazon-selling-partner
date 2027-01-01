public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListReturnReasonCodesResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.FulfillmentOutboundV2020.ListReturnReasonCodesResult?
        public var errors: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.Error]?

        public init(payload: Amazon.`Selling Partner`.FulfillmentOutboundV2020.ListReturnReasonCodesResult? = nil, errors: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
