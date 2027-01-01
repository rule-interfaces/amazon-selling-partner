public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Incentive: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var target: String
        public var type: String
        public var value: Amazon.`Selling Partner`.FulfillmentInbound.Currency

        public init(description: String, target: String, type: String, value: Amazon.`Selling Partner`.FulfillmentInbound.Currency) {
            self.description = description
            self.target = target
            self.type = type
            self.value = value
        }
    }
}
