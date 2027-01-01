import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociatedItem: Hashable, Sendable, JSON.Coded {
        @Named("OrderId")
        public var orderId: String?
        @Named("OrderItemId")
        public var orderItemId: String?
        @Named("AssociationType")
        public var associationType: String?

        public init(orderId: String? = nil, orderItemId: String? = nil, associationType: String? = nil) {
            self.orderId = orderId
            self.orderItemId = orderItemId
            self.associationType = associationType
        }
    }
}
