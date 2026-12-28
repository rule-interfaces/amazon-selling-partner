import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceLevel: Hashable, Sendable, JSON.Coded {
        @Named("serviceTiers")
        public var serviceTiers: [String]?
        @Named("deliveryInterval")
        public var deliveryInterval: Amazon.SellingPartner.FulfillmentOutbound.TimeInterval?

        public init(serviceTiers: [String]? = nil, deliveryInterval: Amazon.SellingPartner.FulfillmentOutbound.TimeInterval? = nil) {
            self.serviceTiers = serviceTiers
            self.deliveryInterval = deliveryInterval
        }
    }
}
