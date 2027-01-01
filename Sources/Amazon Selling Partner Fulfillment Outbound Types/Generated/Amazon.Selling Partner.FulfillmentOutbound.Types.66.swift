public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewOfferServices: Hashable, Sendable, JSON.Coded {
        public var packaging: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewPackagingService?
        public var delivery: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewDeliveryService?
        public var additional: [String: String]?

        public init(
            packaging: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewPackagingService? = nil,
            delivery: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewDeliveryService? = nil,
            additional: [String: String]? = nil
        ) {
            self.packaging = packaging
            self.delivery = delivery
            self.additional = additional
        }
    }
}
