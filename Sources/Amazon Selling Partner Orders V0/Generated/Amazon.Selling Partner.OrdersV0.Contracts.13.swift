public import Amazon_Selling_Partner_Orders_V0_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.OrdersV0.Path.Order {
    public struct OrderItems: Sendable {
        package let contract: AmazonSellingPartnerOrdersV0Contracts.API
        package let orderId: String
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Path.Order {
    public var orderItems: Amazon.`Selling Partner`.OrdersV0.Path.Order.OrderItems { .init(contract: contract, orderId: orderId) }
}

extension Amazon.`Selling Partner`.OrdersV0.Path.Order.OrderItems {
    @available(*, deprecated, message: "Amazon removes it on 27 March 2027. Use Orders.")
    public func list(nextToken: String? = nil) async throws(Amazon.`Selling Partner`.OrdersV0.Failure) -> Amazon.`Selling Partner`.OrdersV0.GetOrderItemsResponse {
        try await self.contract.orders.orderItems.list(orderId: self.orderId, AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.Request.ListQuery(nextToken: nextToken)).body
    }

    @available(*, deprecated, message: "Amazon removes it on 27 March 2027. Use Orders.")
    public func listReply(
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.OrdersV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.Reply.ListHeaders, Amazon.`Selling Partner`.OrdersV0.GetOrderItemsResponse>
    {
        try await self.contract.orders.orderItems.list(orderId: self.orderId, AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.Request.ListQuery(nextToken: nextToken))
    }
}
