import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionStatus: Hashable, Sendable, JSON.Coded {
        @Named("transactionStatus")
        public var transactionStatus: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Transaction?

        public init(transactionStatus: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Transaction? = nil) {
            self.transactionStatus = transactionStatus
        }
    }
}
