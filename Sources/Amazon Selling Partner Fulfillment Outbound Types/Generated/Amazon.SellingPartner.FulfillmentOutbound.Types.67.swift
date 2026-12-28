import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferServiceLevel: Hashable, Sendable, JSON.Coded {
        @Named("serviceTier")
        public var serviceTier: String?
        @Named("deliveryInterval")
        public var deliveryInterval: Amazon.SellingPartner.FulfillmentOutbound.TimeInterval?

        public init(serviceTier: String? = nil, deliveryInterval: Amazon.SellingPartner.FulfillmentOutbound.TimeInterval? = nil) {
            self.serviceTier = serviceTier
            self.deliveryInterval = deliveryInterval
        }
    }
}
