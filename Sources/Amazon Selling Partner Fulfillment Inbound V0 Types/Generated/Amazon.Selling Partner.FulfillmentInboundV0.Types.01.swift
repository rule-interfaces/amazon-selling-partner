public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPrepInstructionsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.FulfillmentInboundV0.GetPrepInstructionsResult?
        public var errors: [Amazon.`Selling Partner`.FulfillmentInboundV0.Error]?

        public init(payload: Amazon.`Selling Partner`.FulfillmentInboundV0.GetPrepInstructionsResult? = nil, errors: [Amazon.`Selling Partner`.FulfillmentInboundV0.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
