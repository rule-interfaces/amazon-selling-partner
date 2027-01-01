public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderDropOffLocation: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var attributes: JSON?

        public init(type: String? = nil, attributes: JSON? = nil) {
            self.type = type
            self.attributes = attributes
        }
    }
}
