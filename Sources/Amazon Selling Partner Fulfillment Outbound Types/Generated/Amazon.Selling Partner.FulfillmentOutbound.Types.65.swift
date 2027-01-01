import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewOfferServiceLevel: Hashable, Sendable, JSON.Coded {
        @Named("serviceTier")
        public var serviceTier: String?
        @Named("deliveryInterval")
        public var deliveryInterval: Amazon.`Selling Partner`.FulfillmentOutbound.TimeInterval?
        @Named("shipInterval")
        public var shipInterval: Amazon.`Selling Partner`.FulfillmentOutbound.TimeInterval?

        public init(
            serviceTier: String? = nil,
            deliveryInterval: Amazon.`Selling Partner`.FulfillmentOutbound.TimeInterval? = nil,
            shipInterval: Amazon.`Selling Partner`.FulfillmentOutbound.TimeInterval? = nil
        ) {
            self.serviceTier = serviceTier
            self.deliveryInterval = deliveryInterval
            self.shipInterval = shipInterval
        }
    }
}
