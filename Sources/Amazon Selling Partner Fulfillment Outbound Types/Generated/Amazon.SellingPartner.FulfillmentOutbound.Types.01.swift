import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewFulfillmentConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("serviceLevel")
        public var serviceLevel: Amazon.SellingPartner.FulfillmentOutbound.PreviewServiceLevel?
        public var services: Amazon.SellingPartner.FulfillmentOutbound.PreviewServices?

        public init(serviceLevel: Amazon.SellingPartner.FulfillmentOutbound.PreviewServiceLevel? = nil, services: Amazon.SellingPartner.FulfillmentOutbound.PreviewServices? = nil) {
            self.serviceLevel = serviceLevel
            self.services = services
        }
    }
}
