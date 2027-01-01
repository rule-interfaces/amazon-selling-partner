public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorList: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Error]

        public init(errors: [Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.Error]) {
            self.errors = errors
        }
    }
}
