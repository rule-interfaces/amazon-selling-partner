import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionStatus: Hashable, Sendable, JSON.Coded {
        @Named("transactionStatus")
        public var transactionStatus: Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.Transaction?

        public init(transactionStatus: Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.Transaction? = nil) {
            self.transactionStatus = transactionStatus
        }
    }
}
