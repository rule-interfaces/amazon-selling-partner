public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingAddress: Hashable, Sendable, JSON.Coded {
        public var city: String
        public var state: String?
        public var country: String?

        public init(city: String, state: String? = nil, country: String? = nil) {
            self.city = city
            self.state = state
            self.country = country
        }
    }
}
