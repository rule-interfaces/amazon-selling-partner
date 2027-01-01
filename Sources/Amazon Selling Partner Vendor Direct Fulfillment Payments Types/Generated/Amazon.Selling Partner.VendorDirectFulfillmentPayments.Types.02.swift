public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitInvoiceResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TransactionReference?
        public var errors: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Error]?

        public init(payload: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.TransactionReference? = nil, errors: [Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
