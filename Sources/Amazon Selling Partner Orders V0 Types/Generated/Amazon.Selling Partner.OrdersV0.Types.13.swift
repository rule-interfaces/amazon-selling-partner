import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItemsBuyerInfoList: Hashable, Sendable, JSON.Coded {
        @Named("OrderItems")
        public var orderItems: [Amazon.`Selling Partner`.OrdersV0.OrderItemBuyerInfo]
        @Named("AmazonOrderId")
        public var amazonOrderId: String
        @Named("NextToken")
        public var nextToken: String?

        public init(orderItems: [Amazon.`Selling Partner`.OrdersV0.OrderItemBuyerInfo], amazonOrderId: String, nextToken: String? = nil) {
            self.orderItems = orderItems
            self.amazonOrderId = amazonOrderId
            self.nextToken = nextToken
        }
    }
}
