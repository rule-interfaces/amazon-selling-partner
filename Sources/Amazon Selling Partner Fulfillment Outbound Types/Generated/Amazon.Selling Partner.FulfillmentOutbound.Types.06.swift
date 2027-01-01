import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferFulfillmentConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("serviceLevel")
        public var serviceLevel: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewServiceLevel?

        public init(serviceLevel: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewServiceLevel? = nil) {
            self.serviceLevel = serviceLevel
        }
    }
}
