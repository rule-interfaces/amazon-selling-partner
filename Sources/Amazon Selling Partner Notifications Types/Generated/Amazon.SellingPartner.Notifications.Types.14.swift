import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSubscriptionsPayload: Hashable, Sendable, JSON.Coded {
        public var subscriptions: [Amazon.SellingPartner.Notifications.Subscription]?
        @Named("nextToken")
        public var nextToken: String?

        public init(subscriptions: [Amazon.SellingPartner.Notifications.Subscription]? = nil, nextToken: String? = nil) {
            self.subscriptions = subscriptions
            self.nextToken = nextToken
        }
    }
}
