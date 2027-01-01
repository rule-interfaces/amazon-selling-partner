import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Money: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String?
        public var amount: String?

        public init(currencyCode: String? = nil, amount: String? = nil) {
            self.currencyCode = currencyCode
            self.amount = amount
        }
    }
}
