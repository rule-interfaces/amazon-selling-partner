public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTransactionResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.TransactionStatus?
        public var errors: [Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.Error]?

        public init(payload: Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.TransactionStatus? = nil, errors: [Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
