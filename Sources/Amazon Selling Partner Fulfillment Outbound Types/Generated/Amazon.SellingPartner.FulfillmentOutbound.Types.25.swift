import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewPlannedShipment: Hashable, Sendable, JSON.Coded {
        public var items: [Amazon.SellingPartner.FulfillmentOutbound.PreviewPlannedShipmentItem]
        @Named("estimatedShippingWeight")
        public var estimatedShippingWeight: Amazon.SellingPartner.FulfillmentOutbound.Weight?
        public var offers: [Amazon.SellingPartner.FulfillmentOutbound.PreviewDeliveryOffer]?

        public init(
            items: [Amazon.SellingPartner.FulfillmentOutbound.PreviewPlannedShipmentItem],
            estimatedShippingWeight: Amazon.SellingPartner.FulfillmentOutbound.Weight? = nil,
            offers: [Amazon.SellingPartner.FulfillmentOutbound.PreviewDeliveryOffer]? = nil
        ) {
            self.items = items
            self.estimatedShippingWeight = estimatedShippingWeight
            self.offers = offers
        }
    }
}
