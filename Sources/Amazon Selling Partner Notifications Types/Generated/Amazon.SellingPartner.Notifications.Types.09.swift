public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDestinationsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: [Amazon.SellingPartner.Notifications.Destination]?
        public var errors: [Amazon.SellingPartner.Notifications.Error]?

        public init(payload: [Amazon.SellingPartner.Notifications.Destination]? = nil, errors: [Amazon.SellingPartner.Notifications.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
