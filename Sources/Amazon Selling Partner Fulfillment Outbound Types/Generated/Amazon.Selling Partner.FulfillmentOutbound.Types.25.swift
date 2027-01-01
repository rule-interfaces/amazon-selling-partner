import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewPlannedShipment: Hashable, Sendable, JSON.Coded {
        public var items: [Amazon.`Selling Partner`.FulfillmentOutbound.PreviewPlannedShipmentItem]
        @Named("estimatedShippingWeight")
        public var estimatedShippingWeight: Amazon.`Selling Partner`.FulfillmentOutbound.Weight?
        public var offers: [Amazon.`Selling Partner`.FulfillmentOutbound.PreviewDeliveryOffer]?

        public init(
            items: [Amazon.`Selling Partner`.FulfillmentOutbound.PreviewPlannedShipmentItem],
            estimatedShippingWeight: Amazon.`Selling Partner`.FulfillmentOutbound.Weight? = nil,
            offers: [Amazon.`Selling Partner`.FulfillmentOutbound.PreviewDeliveryOffer]? = nil
        ) {
            self.items = items
            self.estimatedShippingWeight = estimatedShippingWeight
            self.offers = offers
        }
    }
}
