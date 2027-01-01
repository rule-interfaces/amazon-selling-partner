import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionReference: Hashable, Sendable, JSON.Coded {
        @Named("transactionId")
        public var transactionId: String?

        public init(transactionId: String? = nil) {
            self.transactionId = transactionId
        }
    }
}
