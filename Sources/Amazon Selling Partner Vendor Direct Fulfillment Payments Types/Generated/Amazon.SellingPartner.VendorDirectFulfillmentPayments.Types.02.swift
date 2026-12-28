public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitInvoiceResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.VendorDirectFulfillmentPayments.TransactionReference?
        public var errors: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.Error]?

        public init(payload: Amazon.SellingPartner.VendorDirectFulfillmentPayments.TransactionReference? = nil, errors: [Amazon.SellingPartner.VendorDirectFulfillmentPayments.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
