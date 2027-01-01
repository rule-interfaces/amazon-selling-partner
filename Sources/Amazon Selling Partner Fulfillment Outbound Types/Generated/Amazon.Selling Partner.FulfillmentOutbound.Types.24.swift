public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var unit: String?

        public init(value: String, unit: String? = nil) {
            self.value = value
            self.unit = unit
        }
    }
}
