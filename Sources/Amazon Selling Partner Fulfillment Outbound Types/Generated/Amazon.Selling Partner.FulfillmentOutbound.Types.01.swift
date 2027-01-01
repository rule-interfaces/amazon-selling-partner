import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewFulfillmentConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("serviceLevel")
        public var serviceLevel: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewServiceLevel?
        public var services: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewServices?

        public init(serviceLevel: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewServiceLevel? = nil, services: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewServices? = nil) {
            self.serviceLevel = serviceLevel
            self.services = services
        }
    }
}
