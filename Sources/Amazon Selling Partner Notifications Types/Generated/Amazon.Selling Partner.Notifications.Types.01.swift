public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSubscriptionsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.Notifications.GetSubscriptionsPayload?
        public var errors: [Amazon.`Selling Partner`.Notifications.Error]?

        public init(payload: Amazon.`Selling Partner`.Notifications.GetSubscriptionsPayload? = nil, errors: [Amazon.`Selling Partner`.Notifications.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
