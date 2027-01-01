public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitInvoicesResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.VendorInvoices.TransactionId?
        public var errors: [Amazon.`Selling Partner`.VendorInvoices.Error]?

        public init(payload: Amazon.`Selling Partner`.VendorInvoices.TransactionId? = nil, errors: [Amazon.`Selling Partner`.VendorInvoices.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
