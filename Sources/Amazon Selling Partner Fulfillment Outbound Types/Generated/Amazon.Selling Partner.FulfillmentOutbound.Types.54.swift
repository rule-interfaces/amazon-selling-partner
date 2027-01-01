import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EstimatedPrice: Hashable, Sendable, JSON.Coded {
        @Named("rollupPrices")
        public var rollupPrices: [Amazon.`Selling Partner`.FulfillmentOutbound.RollupPrice]
        @Named("totalPrice")
        public var totalPrice: Amazon.`Selling Partner`.FulfillmentOutbound.Money

        public init(rollupPrices: [Amazon.`Selling Partner`.FulfillmentOutbound.RollupPrice], totalPrice: Amazon.`Selling Partner`.FulfillmentOutbound.Money) {
            self.rollupPrices = rollupPrices
            self.totalPrice = totalPrice
        }
    }
}
