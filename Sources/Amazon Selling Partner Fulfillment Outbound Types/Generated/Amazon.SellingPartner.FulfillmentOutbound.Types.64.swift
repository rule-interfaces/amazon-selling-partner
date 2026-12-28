public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollupPrice: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var value: Amazon.SellingPartner.FulfillmentOutbound.Money

        public init(type: String, value: Amazon.SellingPartner.FulfillmentOutbound.Money) {
            self.type = type
            self.value = value
        }
    }
}
