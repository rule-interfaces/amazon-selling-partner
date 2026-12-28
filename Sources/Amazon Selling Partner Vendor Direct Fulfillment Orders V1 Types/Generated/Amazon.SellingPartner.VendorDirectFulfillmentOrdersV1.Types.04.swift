public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitAcknowledgementResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.TransactionId?
        public var errors: [Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Error]?

        public init(payload: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.TransactionId? = nil, errors: [Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
