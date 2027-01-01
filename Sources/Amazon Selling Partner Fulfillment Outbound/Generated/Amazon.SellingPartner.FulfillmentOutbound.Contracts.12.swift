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
        shipments: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetQuery.Shipments? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) -> Amazon.SellingPartner.FulfillmentOutbound.GetOrderResponse {
        try await self.contract.orders.get(
            orderId: self.orderId,
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetQuery(shipments: shipments),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId)
        ).body
    }

    public func update(
        fulfillmentConfiguration: Amazon.SellingPartner.FulfillmentOutbound.UpdateOrderFulfillmentConfiguration? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) -> JSON {
        try await self.contract.orders.update(
            orderId: self.orderId,
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.UpdateHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.Update(fulfillmentConfiguration: fulfillmentConfiguration)
        ).body
    }

    public func getReply(
        shipments: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetQuery.Shipments? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.GetHeaders, Amazon.SellingPartner.FulfillmentOutbound.GetOrderResponse>
    {
        try await self.contract.orders.get(
            orderId: self.orderId,
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetQuery(shipments: shipments),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.GetHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId)
        )
    }

    public func updateReply(
        fulfillmentConfiguration: Amazon.SellingPartner.FulfillmentOutbound.UpdateOrderFulfillmentConfiguration? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.UpdateHeaders, JSON> {
        try await self.contract.orders.update(
            orderId: self.orderId,
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.UpdateHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.Update(fulfillmentConfiguration: fulfillmentConfiguration)
        )
    }
}
