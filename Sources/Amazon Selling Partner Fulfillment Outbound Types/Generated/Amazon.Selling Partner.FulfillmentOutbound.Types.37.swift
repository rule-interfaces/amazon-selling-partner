public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderServices: Hashable, Sendable, JSON.Coded {
        public var packaging: Amazon.`Selling Partner`.FulfillmentOutbound.PackagingService?
        public var delivery: JSON?
        public var additional: [String: String]?

        public init(packaging: Amazon.`Selling Partner`.FulfillmentOutbound.PackagingService? = nil, delivery: JSON? = nil, additional: [String: String]? = nil) {
            self.packaging = packaging
            self.delivery = delivery
            self.additional = additional
        }
    }
}
