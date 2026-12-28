public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPrepInstructionsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.FulfillmentInboundV0.GetPrepInstructionsResult?
        public var errors: [Amazon.SellingPartner.FulfillmentInboundV0.Error]?

        public init(payload: Amazon.SellingPartner.FulfillmentInboundV0.GetPrepInstructionsResult? = nil, errors: [Amazon.SellingPartner.FulfillmentInboundV0.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
