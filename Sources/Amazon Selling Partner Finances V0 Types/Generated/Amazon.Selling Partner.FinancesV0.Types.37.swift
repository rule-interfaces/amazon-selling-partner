import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Currency: Hashable, Sendable, JSON.Coded {
        @Named("CurrencyCode")
        public var currencyCode: String?
        @Named("CurrencyAmount")
        public var currencyAmount: JSON.Decimal?

        public init(currencyCode: String? = nil, currencyAmount: JSON.Decimal? = nil) {
            self.currencyCode = currencyCode
            self.currencyAmount = currencyAmount
        }
    }
}
