import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorTransactionStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionStatus: Hashable, Sendable, JSON.Coded {
        @Named("transactionStatus")
        public var transactionStatus: Amazon.SellingPartner.VendorTransactionStatus.Transaction?

        public init(transactionStatus: Amazon.SellingPartner.VendorTransactionStatus.Transaction? = nil) {
            self.transactionStatus = transactionStatus
        }
    }
}
