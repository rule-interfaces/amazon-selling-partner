public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteSubscriptionByIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.SellingPartner.Notifications.Error]?

        public init(errors: [Amazon.SellingPartner.Notifications.Error]? = nil) {
            self.errors = errors
        }
    }
}
