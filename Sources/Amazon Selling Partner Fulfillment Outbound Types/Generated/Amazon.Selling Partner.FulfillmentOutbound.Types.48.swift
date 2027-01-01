import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderResponseFulfillmentConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("serviceLevel")
        public var serviceLevel: Amazon.`Selling Partner`.FulfillmentOutbound.ServiceLevel?
        public var action: String?
        public var policy: String?
        public var services: Amazon.`Selling Partner`.FulfillmentOutbound.OrderServices?

        public init(
            serviceLevel: Amazon.`Selling Partner`.FulfillmentOutbound.ServiceLevel? = nil,
            action: String? = nil,
            policy: String? = nil,
            services: Amazon.`Selling Partner`.FulfillmentOutbound.OrderServices? = nil
        ) {
            self.serviceLevel = serviceLevel
            self.action = action
            self.policy = policy
            self.services = services
        }
    }
}
