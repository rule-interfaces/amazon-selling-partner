public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendTestNotificationResponse: Hashable, Sendable, JSON.Coded {
        public var payload: JSON?
        public var errors: [Amazon.`Selling Partner`.Notifications.Error]?

        public init(payload: JSON? = nil, errors: [Amazon.`Selling Partner`.Notifications.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
