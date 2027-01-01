public import Amazon_Selling_Partner_Orders_V0_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.OrdersV0.Path.Order {
    public struct BuyerInfo: Sendable {
        package let contract: AmazonSellingPartnerOrdersV0Contracts.API
        package let orderId: String
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Path.Order {
    public var buyerInfo: Amazon.`Selling Partner`.OrdersV0.Path.Order.BuyerInfo { .init(contract: contract, orderId: orderId) }
}

extension Amazon.`Selling Partner`.OrdersV0.Path.Order.BuyerInfo {
    @available(*, deprecated, message: "Amazon removes it on 27 March 2027. Use Orders.")
    public func get() async throws(Amazon.`Selling Partner`.OrdersV0.Failure) -> Amazon.`Selling Partner`.OrdersV0.GetOrderBuyerInfoResponse {
        try await self.contract.orders.buyerInfo.get(orderId: self.orderId).body
    }

    @available(*, deprecated, message: "Amazon removes it on 27 March 2027. Use Orders.")
    public func getReply() async throws(Amazon.`Selling Partner`.OrdersV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerOrdersV0Contracts.API.Orders.BuyerInfo.Reply.GetHeaders, Amazon.`Selling Partner`.OrdersV0.GetOrderBuyerInfoResponse>
    {
        try await self.contract.orders.buyerInfo.get(orderId: self.orderId)
    }
}
