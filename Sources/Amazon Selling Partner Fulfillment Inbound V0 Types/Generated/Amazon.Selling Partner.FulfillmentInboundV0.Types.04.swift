public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetShipmentItemsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.FulfillmentInboundV0.GetShipmentItemsResult?
        public var errors: [Amazon.`Selling Partner`.FulfillmentInboundV0.Error]?

        public init(payload: Amazon.`Selling Partner`.FulfillmentInboundV0.GetShipmentItemsResult? = nil, errors: [Amazon.`Selling Partner`.FulfillmentInboundV0.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
