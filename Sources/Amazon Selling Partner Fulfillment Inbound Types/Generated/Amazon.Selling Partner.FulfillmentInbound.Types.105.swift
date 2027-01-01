public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoxRequirements: Hashable, Sendable, JSON.Coded {
        public var weight: Amazon.`Selling Partner`.FulfillmentInbound.WeightRange

        public init(weight: Amazon.`Selling Partner`.FulfillmentInbound.WeightRange) {
            self.weight = weight
        }
    }
}
