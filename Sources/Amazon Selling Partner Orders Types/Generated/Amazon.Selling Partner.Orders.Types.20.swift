import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Money: Hashable, Sendable, JSON.Coded {
        public var amount: String
        @Named("currencyCode")
        public var currencyCode: String

        public init(amount: String, currencyCode: String) {
            self.amount = amount
            self.currencyCode = currencyCode
        }
    }
}
