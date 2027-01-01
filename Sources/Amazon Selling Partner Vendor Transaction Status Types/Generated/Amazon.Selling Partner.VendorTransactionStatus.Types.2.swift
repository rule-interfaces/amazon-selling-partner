import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorTransactionStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionStatus: Hashable, Sendable, JSON.Coded {
        @Named("transactionStatus")
        public var transactionStatus: Amazon.`Selling Partner`.VendorTransactionStatus.Transaction?

        public init(transactionStatus: Amazon.`Selling Partner`.VendorTransactionStatus.Transaction? = nil) {
            self.transactionStatus = transactionStatus
        }
    }
}
