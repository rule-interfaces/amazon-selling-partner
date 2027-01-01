public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemServices: Hashable, Sendable, JSON.Coded {
        public var packaging: Amazon.`Selling Partner`.FulfillmentOutbound.OrderLineItemPackagingService?
        public var delivery: Amazon.`Selling Partner`.FulfillmentOutbound.OrderLineItemDeliveryService?

        public init(
            packaging: Amazon.`Selling Partner`.FulfillmentOutbound.OrderLineItemPackagingService? = nil,
            delivery: Amazon.`Selling Partner`.FulfillmentOutbound.OrderLineItemDeliveryService? = nil
        ) {
            self.packaging = packaging
            self.delivery = delivery
        }
    }
}
