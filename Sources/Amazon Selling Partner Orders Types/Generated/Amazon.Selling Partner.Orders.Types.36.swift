public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TradeIn: Hashable, Sendable, JSON.Coded {
        public var product: Amazon.`Selling Partner`.Orders.TradeInProduct?
        public var condition: Amazon.`Selling Partner`.Orders.TradeInCondition?
        public var valuation: Amazon.`Selling Partner`.Orders.TradeInValuation?

        public init(
            product: Amazon.`Selling Partner`.Orders.TradeInProduct? = nil,
            condition: Amazon.`Selling Partner`.Orders.TradeInCondition? = nil,
            valuation: Amazon.`Selling Partner`.Orders.TradeInValuation? = nil
        ) {
            self.product = product
            self.condition = condition
            self.valuation = valuation
        }
    }
}
