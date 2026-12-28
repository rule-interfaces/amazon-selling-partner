public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrderResponse: Hashable, Sendable, JSON.Coded {
        public var order: Amazon.SellingPartner.Orders.Order

        @inline(never)
        public init(order: Amazon.SellingPartner.Orders.Order) {
            self.order = order
        }
    }
}
