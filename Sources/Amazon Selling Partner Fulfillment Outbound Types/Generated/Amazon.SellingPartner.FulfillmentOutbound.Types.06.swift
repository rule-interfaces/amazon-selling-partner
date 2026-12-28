import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferFulfillmentConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("serviceLevel")
        public var serviceLevel: Amazon.SellingPartner.FulfillmentOutbound.PreviewServiceLevel?

        public init(serviceLevel: Amazon.SellingPartner.FulfillmentOutbound.PreviewServiceLevel? = nil) {
            self.serviceLevel = serviceLevel
        }
    }
}
