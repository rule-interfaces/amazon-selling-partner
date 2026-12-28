import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderResponseFulfillmentConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("serviceLevel")
        public var serviceLevel: Amazon.SellingPartner.FulfillmentOutbound.ServiceLevel?
        public var action: String?
        public var policy: String?
        public var services: Amazon.SellingPartner.FulfillmentOutbound.OrderServices?

        public init(
            serviceLevel: Amazon.SellingPartner.FulfillmentOutbound.ServiceLevel? = nil,
            action: String? = nil,
            policy: String? = nil,
            services: Amazon.SellingPartner.FulfillmentOutbound.OrderServices? = nil
        ) {
            self.serviceLevel = serviceLevel
            self.action = action
            self.policy = policy
            self.services = services
        }
    }
}
