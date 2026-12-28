import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionId: Hashable, Sendable, JSON.Coded {
        @Named("transactionId")
        public var transactionId: String?

        public init(transactionId: String? = nil) {
            self.transactionId = transactionId
        }
    }
}
