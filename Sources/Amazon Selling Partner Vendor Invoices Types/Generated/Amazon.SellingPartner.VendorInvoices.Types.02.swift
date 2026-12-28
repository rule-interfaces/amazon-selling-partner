public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitInvoicesResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.VendorInvoices.TransactionId?
        public var errors: [Amazon.SellingPartner.VendorInvoices.Error]?

        public init(payload: Amazon.SellingPartner.VendorInvoices.TransactionId? = nil, errors: [Amazon.SellingPartner.VendorInvoices.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
