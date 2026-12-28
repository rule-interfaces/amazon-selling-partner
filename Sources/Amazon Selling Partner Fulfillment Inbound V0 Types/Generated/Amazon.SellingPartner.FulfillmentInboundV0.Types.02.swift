public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLabelsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.FulfillmentInboundV0.LabelDownloadURL?
        public var errors: [Amazon.SellingPartner.FulfillmentInboundV0.Error]?

        public init(payload: Amazon.SellingPartner.FulfillmentInboundV0.LabelDownloadURL? = nil, errors: [Amazon.SellingPartner.FulfillmentInboundV0.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
