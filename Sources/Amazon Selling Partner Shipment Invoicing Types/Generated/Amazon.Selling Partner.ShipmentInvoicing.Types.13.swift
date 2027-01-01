import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Money: Hashable, Sendable, JSON.Coded {
        @Named("CurrencyCode")
        public var currencyCode: String?
        @Named("Amount")
        public var amount: String?

        public init(currencyCode: String? = nil, amount: String? = nil) {
            self.currencyCode = currencyCode
            self.amount = amount
        }
    }
}
