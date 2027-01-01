public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountThreshold: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var currency: Amazon.`Selling Partner`.ProductPricing.MoneyType

        public init(type: String, currency: Amazon.`Selling Partner`.ProductPricing.MoneyType) {
            self.type = type
            self.currency = currency
        }
    }
}
