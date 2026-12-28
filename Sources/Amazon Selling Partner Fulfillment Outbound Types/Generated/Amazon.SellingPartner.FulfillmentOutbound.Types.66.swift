public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewOfferServices: Hashable, Sendable, JSON.Coded {
        public var packaging: Amazon.SellingPartner.FulfillmentOutbound.PreviewPackagingService?
        public var delivery: Amazon.SellingPartner.FulfillmentOutbound.PreviewDeliveryService?
        public var additional: [String: String]?

        public init(
            packaging: Amazon.SellingPartner.FulfillmentOutbound.PreviewPackagingService? = nil,
            delivery: Amazon.SellingPartner.FulfillmentOutbound.PreviewDeliveryService? = nil,
            additional: [String: String]? = nil
        ) {
            self.packaging = packaging
            self.delivery = delivery
            self.additional = additional
        }
    }
}
