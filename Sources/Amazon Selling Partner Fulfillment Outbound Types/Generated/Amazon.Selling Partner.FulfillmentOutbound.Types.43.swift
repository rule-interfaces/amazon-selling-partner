public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Weight: Hashable, Sendable, JSON.Coded {
        public var unit: String
        public var value: String

        public init(unit: String, value: String) {
            self.unit = unit
            self.value = value
        }
    }
}
