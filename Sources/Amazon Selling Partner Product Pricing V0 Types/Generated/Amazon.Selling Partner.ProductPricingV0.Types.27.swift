import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoneyType: Hashable, Sendable, JSON.Coded {
        @Named("CurrencyCode")
        public var currencyCode: String?
        @Named("Amount")
        public var amount: JSON.Decimal?

        public init(currencyCode: String? = nil, amount: JSON.Decimal? = nil) {
            self.currencyCode = currencyCode
            self.amount = amount
        }
    }
}
