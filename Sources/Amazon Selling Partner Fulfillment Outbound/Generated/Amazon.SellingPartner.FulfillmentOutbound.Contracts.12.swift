public import Amazon_Selling_Partner_Fulfillment_Outbound_Types
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Amazon.SellingPartner.FulfillmentOutbound.Path {
    public struct Order: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundContracts.API
        package let orderId: String
    }
}

extension Amazon.SellingPartner.FulfillmentOutbound.Path {
    public func order(_ orderId: String) -> Amazon.SellingPartner.FulfillmentOutbound.Path.Order { .init(contract: contract, orderId: orderId) }
}

extension Amazon.SellingPartner.FulfillmentOutbound.Path.Order {
    public func get(
        _ query: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetQuery,
        _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetHeaders
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) -> Amazon.SellingPartner.FulfillmentOutbound.GetOrderResponse {
        try await self.contract.orders.get(orderId: self.orderId, query, headers).body
    }

    public func update(
        _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.UpdateHeaders,
        _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.Update
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) -> JSON {
        try await self.contract.orders.update(orderId: self.orderId, headers, request).body
    }

    public func getReply(
        _ query: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetQuery,
        _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetHeaders
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.GetHeaders, Amazon.SellingPartner.FulfillmentOutbound.GetOrderResponse>
    {
        try await self.contract.orders.get(orderId: self.orderId, query, headers)
    }

    public func updateReply(
        _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.UpdateHeaders,
        _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.Update
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.UpdateHeaders, JSON> {
        try await self.contract.orders.update(orderId: self.orderId, headers, request)
    }
}
