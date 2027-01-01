import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociatedOrderItem: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String?
        @Named("orderItemId")
        public var orderItemId: String?
        @Named("associationType")
        public var associationType: String?
        public var asin: String?
        @Named("purchasePrice")
        public var purchasePrice: Amazon.`Selling Partner`.Orders.Money?

        public init(orderId: String? = nil, orderItemId: String? = nil, associationType: String? = nil, asin: String? = nil, purchasePrice: Amazon.`Selling Partner`.Orders.Money? = nil) {
            self.orderId = orderId
            self.orderItemId = orderItemId
            self.associationType = associationType
            self.asin = asin
            self.purchasePrice = purchasePrice
        }
    }
}
