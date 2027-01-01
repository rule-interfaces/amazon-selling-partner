public import Amazon_Selling_Partner_Orders_V0_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.OrdersV0.Path.Order.OrderItems {
    public struct BuyerInfo: Sendable {
        package let contract: AmazonSellingPartnerOrdersV0Contracts.API
        package let orderId: String
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Path.Order.OrderItems {
    public var buyerInfo: Amazon.`Selling Partner`.OrdersV0.Path.Order.OrderItems.BuyerInfo { .init(contract: contract, orderId: orderId) }
}

extension Amazon.`Selling Partner`.OrdersV0.Path.Order.OrderItems.BuyerInfo {
    @available(*, deprecated, message: "Amazon removes it on 27 March 2027. Use Orders.")
    public func get(nextToken: String? = nil) async throws(Amazon.`Selling Partner`.OrdersV0.Failure) -> Amazon.`Selling Partner`.OrdersV0.GetOrderItemsBuyerInfoResponse {
        try await self.contract.orders.orderItems.buyerInfo.get(
            orderId: self.orderId,
            AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.BuyerInfo.Request.GetQuery(nextToken: nextToken)
        ).body
    }

    @available(*, deprecated, message: "Amazon removes it on 27 March 2027. Use Orders.")
    public func getReply(
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.OrdersV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.BuyerInfo.Reply.GetHeaders, Amazon.`Selling Partner`.OrdersV0.GetOrderItemsBuyerInfoResponse>
    {
        try await self.contract.orders.orderItems.buyerInfo.get(orderId: self.orderId, AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.BuyerInfo.Request.GetQuery(nextToken: nextToken))
    }
}
