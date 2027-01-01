public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemFulfillmentConfiguration: Hashable, Sendable, JSON.Coded {
        public var services: Amazon.`Selling Partner`.FulfillmentOutbound.OrderLineItemServices?

        public init(services: Amazon.`Selling Partner`.FulfillmentOutbound.OrderLineItemServices? = nil) {
            self.services = services
        }
    }
}
