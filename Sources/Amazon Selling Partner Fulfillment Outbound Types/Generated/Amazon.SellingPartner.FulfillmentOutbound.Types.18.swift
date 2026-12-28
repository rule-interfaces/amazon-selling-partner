public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrderResponse: Hashable, Sendable, JSON.Coded {
        public var order: Amazon.SellingPartner.FulfillmentOutbound.FulfillmentOrder

        public init(order: Amazon.SellingPartner.FulfillmentOutbound.FulfillmentOrder) {
            self.order = order
        }
    }
}
