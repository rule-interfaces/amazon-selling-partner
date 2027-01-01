public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOrderFulfillmentConfiguration: Hashable, Sendable, JSON.Coded {
        public var action: String?

        public init(action: String? = nil) {
            self.action = action
        }
    }
}
