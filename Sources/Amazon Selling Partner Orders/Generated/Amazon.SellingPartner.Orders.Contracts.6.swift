public import Amazon_Selling_Partner_Orders_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Orders.Path {
    public struct Order: Sendable {
        package let contract: AmazonSellingPartnerOrdersContracts.API
        package let orderId: String
    }
}

extension Amazon.SellingPartner.Orders.Path {
    public func order(_ orderId: String) -> Amazon.SellingPartner.Orders.Path.Order { .init(contract: contract, orderId: orderId) }
}

extension Amazon.SellingPartner.Orders.Path.Order {
    public func get(
        includedData: Amazon.SellingPartner.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.GetQuery.IncludedData>? = nil
    ) async throws(Amazon.SellingPartner.Orders.Failure) -> Amazon.SellingPartner.Orders.GetOrderResponse {
        try await self.contract.orders.get(orderId: self.orderId, AmazonSellingPartnerOrdersContracts.API.Orders.Request.GetQuery(includedData: includedData)).body
    }

    public func getReply(
        includedData: Amazon.SellingPartner.Orders.Joined<AmazonSellingPartnerOrdersContracts.API.Orders.Request.GetQuery.IncludedData>? = nil
    ) async throws(Amazon.SellingPartner.Orders.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerOrdersContracts.API.Orders.Reply.GetHeaders, Amazon.SellingPartner.Orders.GetOrderResponse> {
        try await self.contract.orders.get(orderId: self.orderId, AmazonSellingPartnerOrdersContracts.API.Orders.Request.GetQuery(includedData: includedData))
    }
}
