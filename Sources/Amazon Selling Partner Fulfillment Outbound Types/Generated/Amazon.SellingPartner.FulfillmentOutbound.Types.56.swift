import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferOptionFulfillmentConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("serviceLevel")
        public var serviceLevel: Amazon.SellingPartner.FulfillmentOutbound.OfferServiceLevel?

        public init(serviceLevel: Amazon.SellingPartner.FulfillmentOutbound.OfferServiceLevel? = nil) {
            self.serviceLevel = serviceLevel
        }
    }
}
