import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferOptionFulfillmentConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("serviceLevel")
        public var serviceLevel: Amazon.`Selling Partner`.FulfillmentOutbound.OfferServiceLevel?

        public init(serviceLevel: Amazon.`Selling Partner`.FulfillmentOutbound.OfferServiceLevel? = nil) {
            self.serviceLevel = serviceLevel
        }
    }
}
