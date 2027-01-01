public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrderItemsBuyerInfoResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.OrdersV0.OrderItemsBuyerInfoList?
        public var errors: [Amazon.`Selling Partner`.OrdersV0.Error]?

        public init(payload: Amazon.`Selling Partner`.OrdersV0.OrderItemsBuyerInfoList? = nil, errors: [Amazon.`Selling Partner`.OrdersV0.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
