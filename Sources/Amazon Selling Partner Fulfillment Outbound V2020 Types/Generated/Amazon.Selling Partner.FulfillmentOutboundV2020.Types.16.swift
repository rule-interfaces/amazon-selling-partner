public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFulfillmentOrderResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFulfillmentOrderResult?
        public var errors: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.Error]?

        @inline(never)
        public init(payload: Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFulfillmentOrderResult? = nil, errors: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
