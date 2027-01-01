public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewServices: Hashable, Sendable, JSON.Coded {
        public var packaging: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewPackagingService?
        public var additional: [String: String]?

        public init(packaging: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewPackagingService? = nil, additional: [String: String]? = nil) {
            self.packaging = packaging
            self.additional = additional
        }
    }
}
