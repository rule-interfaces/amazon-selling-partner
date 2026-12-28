public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentTransactions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorList: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.SellingPartner.VendorDirectFulfillmentTransactions.Error]

        public init(errors: [Amazon.SellingPartner.VendorDirectFulfillmentTransactions.Error]) {
            self.errors = errors
        }
    }
}
