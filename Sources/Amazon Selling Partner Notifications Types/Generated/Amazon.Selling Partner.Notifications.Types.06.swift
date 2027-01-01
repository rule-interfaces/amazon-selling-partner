public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteSubscriptionByIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.`Selling Partner`.Notifications.Error]?

        public init(errors: [Amazon.`Selling Partner`.Notifications.Error]? = nil) {
            self.errors = errors
        }
    }
}
