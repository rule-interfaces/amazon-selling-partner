public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSubscriptionsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.Notifications.GetSubscriptionsPayload?
        public var errors: [Amazon.SellingPartner.Notifications.Error]?

        public init(payload: Amazon.SellingPartner.Notifications.GetSubscriptionsPayload? = nil, errors: [Amazon.SellingPartner.Notifications.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
