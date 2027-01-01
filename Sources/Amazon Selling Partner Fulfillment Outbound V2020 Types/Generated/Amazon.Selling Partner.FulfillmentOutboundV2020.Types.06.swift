public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFulfillmentReturnResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateFulfillmentReturnResult?
        public var errors: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.Error]?

        public init(payload: Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateFulfillmentReturnResult? = nil, errors: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
