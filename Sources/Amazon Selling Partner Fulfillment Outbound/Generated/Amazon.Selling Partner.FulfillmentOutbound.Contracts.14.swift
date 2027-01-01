public import Amazon_Selling_Partner_Fulfillment_Outbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path.Order {
    public struct Status: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundContracts.API
        package let orderId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path.Order {
    public var status: Amazon.`Selling Partner`.FulfillmentOutbound.Path.Order.Status { .init(contract: contract, orderId: orderId) }
}

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path.Order.Status {
    public func update(status: String, xAmznFulfillmentServiceId: String? = nil) async throws(Amazon.`Selling Partner`.FulfillmentOutbound.Failure) {
        _ = try await self.contract.orders.status.update(
            orderId: self.orderId,
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Request.UpdateHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Request.Update(status: status)
        )
    }

    public func updateReply(
        status: String,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Reply.UpdateHeaders, HTTP.Reply.Nothing>
    {
        try await self.contract.orders.status.update(
            orderId: self.orderId,
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Request.UpdateHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Request.Update(status: status)
        )
    }
}
