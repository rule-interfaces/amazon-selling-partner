import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewOfferFulfillmentConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("serviceLevel")
        public var serviceLevel: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewOfferServiceLevel?
        public var services: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewOfferServices?

        public init(serviceLevel: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewOfferServiceLevel? = nil, services: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewOfferServices? = nil) {
            self.serviceLevel = serviceLevel
            self.services = services
        }
    }
}
