import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.FinanceRemittance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Currency: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String
        @Named("currencyAmount")
        public var currencyAmount: JSON.Decimal

        public init(currencyCode: String, currencyAmount: JSON.Decimal) {
            self.currencyCode = currencyCode
            self.currencyAmount = currencyAmount
        }
    }
}
