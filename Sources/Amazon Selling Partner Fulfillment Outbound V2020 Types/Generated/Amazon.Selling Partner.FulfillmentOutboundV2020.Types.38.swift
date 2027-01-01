import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeliveryOffersResult: Hashable, Sendable, JSON.Coded {
        @Named("deliveryOffers")
        public var deliveryOffers: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryOffer]?

        public init(deliveryOffers: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryOffer]? = nil) {
            self.deliveryOffers = deliveryOffers
        }
    }
}
