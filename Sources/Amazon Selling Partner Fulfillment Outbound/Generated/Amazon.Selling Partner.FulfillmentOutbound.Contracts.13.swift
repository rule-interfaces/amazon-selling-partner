public import Amazon_Selling_Partner_Fulfillment_Outbound_Types
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path.Order {
    public struct Cancel: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundContracts.API
        package let orderId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path.Order {
    public var cancel: Amazon.`Selling Partner`.FulfillmentOutbound.Path.Order.Cancel { .init(contract: contract, orderId: orderId) }
}

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path.Order.Cancel {
    public func callAsFunction(xAmznFulfillmentServiceId: String? = nil) async throws(Amazon.`Selling Partner`.FulfillmentOutbound.Failure) -> JSON {
        try await self.contract.orders.cancel(
            orderId: self.orderId,
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Cancel.RequestValues.CallAsFunctionHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId)
        ).body
    }

    public func reply(
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutbound.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Cancel.Reply.CallAsFunctionHeaders, JSON> {
        try await self.contract.orders.cancel(
            orderId: self.orderId,
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Cancel.RequestValues.CallAsFunctionHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId)
        )
    }
}
