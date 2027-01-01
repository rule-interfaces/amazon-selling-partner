public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBillOfLadingResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.FulfillmentInboundV0.BillOfLadingDownloadURL?
        public var errors: [Amazon.`Selling Partner`.FulfillmentInboundV0.Error]?

        public init(payload: Amazon.`Selling Partner`.FulfillmentInboundV0.BillOfLadingDownloadURL? = nil, errors: [Amazon.`Selling Partner`.FulfillmentInboundV0.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
