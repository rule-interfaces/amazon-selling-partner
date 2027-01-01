public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeliveryOffersTerms: Hashable, Sendable, JSON.Coded {
        public var origin: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Origin
        public var destination: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Destination

        public init(origin: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Origin, destination: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Destination) {
            self.origin = origin
            self.destination = destination
        }
    }
}
