public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorTransactionStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTransactionResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.VendorTransactionStatus.TransactionStatus?
        public var errors: [Amazon.`Selling Partner`.VendorTransactionStatus.Error]?

        public init(payload: Amazon.`Selling Partner`.VendorTransactionStatus.TransactionStatus? = nil, errors: [Amazon.`Selling Partner`.VendorTransactionStatus.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
