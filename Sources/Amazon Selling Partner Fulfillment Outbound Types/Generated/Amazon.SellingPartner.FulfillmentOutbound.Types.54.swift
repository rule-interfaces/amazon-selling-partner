import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EstimatedPrice: Hashable, Sendable, JSON.Coded {
        @Named("rollupPrices")
        public var rollupPrices: [Amazon.SellingPartner.FulfillmentOutbound.RollupPrice]
        @Named("totalPrice")
        public var totalPrice: Amazon.SellingPartner.FulfillmentOutbound.Money

        public init(rollupPrices: [Amazon.SellingPartner.FulfillmentOutbound.RollupPrice], totalPrice: Amazon.SellingPartner.FulfillmentOutbound.Money) {
            self.rollupPrices = rollupPrices
            self.totalPrice = totalPrice
        }
    }
}
