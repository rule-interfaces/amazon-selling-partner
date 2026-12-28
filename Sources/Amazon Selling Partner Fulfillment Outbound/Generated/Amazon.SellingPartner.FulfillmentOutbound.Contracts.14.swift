public import Amazon_Selling_Partner_Fulfillment_Outbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentOutbound.Path.Order {
    public struct Status: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundContracts.API
        package let orderId: String
    }
}

extension Amazon.SellingPartner.FulfillmentOutbound.Path.Order {
    public var status: Amazon.SellingPartner.FulfillmentOutbound.Path.Order.Status { .init(contract: contract, orderId: orderId) }
}

extension Amazon.SellingPartner.FulfillmentOutbound.Path.Order.Status {
    public func update(
        _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Request.UpdateHeaders,
        _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Request.Update
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) {
        _ = try await self.contract.orders.status.update(orderId: self.orderId, headers, request)
    }

    public func updateReply(
        _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Request.UpdateHeaders,
        _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Request.Update
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Reply.UpdateHeaders, HTTP.Reply.Nothing>
    {
        try await self.contract.orders.status.update(orderId: self.orderId, headers, request)
    }
}
