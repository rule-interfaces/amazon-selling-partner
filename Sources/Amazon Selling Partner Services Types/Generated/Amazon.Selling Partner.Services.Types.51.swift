public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoneyAmount: Hashable, Sendable, JSON.Coded {
        public var value: JSON.Decimal
        public var currency: String

        public init(value: JSON.Decimal, currency: String) {
            self.value = value
            self.currency = currency
        }
    }
}
