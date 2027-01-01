import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoneyType: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String?
        public var amount: JSON.Decimal?

        public init(currencyCode: String? = nil, amount: JSON.Decimal? = nil) {
            self.currencyCode = currencyCode
            self.amount = amount
        }
    }
}
