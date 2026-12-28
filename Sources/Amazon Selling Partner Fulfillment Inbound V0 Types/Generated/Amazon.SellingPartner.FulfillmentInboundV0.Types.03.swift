public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBillOfLadingResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.FulfillmentInboundV0.BillOfLadingDownloadURL?
        public var errors: [Amazon.SellingPartner.FulfillmentInboundV0.Error]?

        public init(payload: Amazon.SellingPartner.FulfillmentInboundV0.BillOfLadingDownloadURL? = nil, errors: [Amazon.SellingPartner.FulfillmentInboundV0.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
