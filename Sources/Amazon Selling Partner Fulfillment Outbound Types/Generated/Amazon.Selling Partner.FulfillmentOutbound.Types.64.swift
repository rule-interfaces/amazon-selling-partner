public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollupPrice: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var value: Amazon.`Selling Partner`.FulfillmentOutbound.Money

        public init(type: String, value: Amazon.`Selling Partner`.FulfillmentOutbound.Money) {
            self.type = type
            self.value = value
        }
    }
}
