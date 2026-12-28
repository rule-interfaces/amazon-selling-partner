public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendTestNotificationResponse: Hashable, Sendable, JSON.Coded {
        public var payload: JSON?
        public var errors: [Amazon.SellingPartner.Notifications.Error]?

        public init(payload: JSON? = nil, errors: [Amazon.SellingPartner.Notifications.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
