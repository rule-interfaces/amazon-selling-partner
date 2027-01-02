public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentOrderStatusAmount: Hashable, Sendable, JSON.Coded {
        public var unit: String
        public var value: String
        @Rest
        public var additional: [String: JSON]

        public init(unit: String, value: String, additional: [String: JSON] = [:]) {
            self.unit = unit
            self.value = value
            self.additional = additional
        }
    }
}
