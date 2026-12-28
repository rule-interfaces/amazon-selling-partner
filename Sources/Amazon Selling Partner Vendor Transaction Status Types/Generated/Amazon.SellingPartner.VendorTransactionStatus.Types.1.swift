public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorTransactionStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTransactionResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.VendorTransactionStatus.TransactionStatus?
        public var errors: [Amazon.SellingPartner.VendorTransactionStatus.Error]?

        public init(payload: Amazon.SellingPartner.VendorTransactionStatus.TransactionStatus? = nil, errors: [Amazon.SellingPartner.VendorTransactionStatus.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
