import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentTransactions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionStatus: Hashable, Sendable, JSON.Coded {
        @Named("transactionStatus")
        public var transactionStatus: Amazon.SellingPartner.VendorDirectFulfillmentTransactions.Transaction?

        public init(transactionStatus: Amazon.SellingPartner.VendorDirectFulfillmentTransactions.Transaction? = nil) {
            self.transactionStatus = transactionStatus
        }
    }
}
