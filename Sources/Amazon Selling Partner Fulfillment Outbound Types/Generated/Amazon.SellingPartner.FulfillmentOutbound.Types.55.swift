import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewOfferFulfillmentConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("serviceLevel")
        public var serviceLevel: Amazon.SellingPartner.FulfillmentOutbound.PreviewOfferServiceLevel?
        public var services: Amazon.SellingPartner.FulfillmentOutbound.PreviewOfferServices?

        public init(serviceLevel: Amazon.SellingPartner.FulfillmentOutbound.PreviewOfferServiceLevel? = nil, services: Amazon.SellingPartner.FulfillmentOutbound.PreviewOfferServices? = nil) {
            self.serviceLevel = serviceLevel
            self.services = services
        }
    }
}
