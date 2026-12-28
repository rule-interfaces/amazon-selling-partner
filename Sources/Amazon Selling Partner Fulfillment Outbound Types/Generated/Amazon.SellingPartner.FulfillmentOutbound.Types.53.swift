public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItemServices: Hashable, Sendable, JSON.Coded {
        public var packaging: Amazon.SellingPartner.FulfillmentOutbound.OrderLineItemPackagingService?
        public var delivery: Amazon.SellingPartner.FulfillmentOutbound.OrderLineItemDeliveryService?

        public init(
            packaging: Amazon.SellingPartner.FulfillmentOutbound.OrderLineItemPackagingService? = nil,
            delivery: Amazon.SellingPartner.FulfillmentOutbound.OrderLineItemDeliveryService? = nil
        ) {
            self.packaging = packaging
            self.delivery = delivery
        }
    }
}
