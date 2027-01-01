import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionStatus: Hashable, Sendable, JSON.Coded {
        @Named("transactionStatus")
        public var transactionStatus: Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Transaction?

        public init(transactionStatus: Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Transaction? = nil) {
            self.transactionStatus = transactionStatus
        }
    }
}
