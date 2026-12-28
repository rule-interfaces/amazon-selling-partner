public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrderResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.OrdersV0.Order?
        public var errors: [Amazon.SellingPartner.OrdersV0.Error]?

        @inline(never)
        public init(payload: Amazon.SellingPartner.OrdersV0.Order? = nil, errors: [Amazon.SellingPartner.OrdersV0.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
