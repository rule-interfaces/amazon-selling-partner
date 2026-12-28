public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TradeIn: Hashable, Sendable, JSON.Coded {
        public var product: Amazon.SellingPartner.Orders.TradeInProduct?
        public var condition: Amazon.SellingPartner.Orders.TradeInCondition?
        public var valuation: Amazon.SellingPartner.Orders.TradeInValuation?

        public init(
            product: Amazon.SellingPartner.Orders.TradeInProduct? = nil,
            condition: Amazon.SellingPartner.Orders.TradeInCondition? = nil,
            valuation: Amazon.SellingPartner.Orders.TradeInValuation? = nil
        ) {
            self.product = product
            self.condition = condition
            self.valuation = valuation
        }
    }
}
