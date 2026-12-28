public import Amazon_Selling_Partner_Fulfillment_Outbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentOutbound.Path.Order {
    public struct Package: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundContracts.API
        package let orderId: String
        package let packageId: String
    }
}

extension Amazon.SellingPartner.FulfillmentOutbound.Path.Order {
    public func package(_ packageId: String) -> Amazon.SellingPartner.FulfillmentOutbound.Path.Order.Package { .init(contract: contract, orderId: orderId, packageId: packageId) }
}

extension Amazon.SellingPartner.FulfillmentOutbound.Path.Order.Package {
    public func update(
        _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Packages.Request.UpdateHeaders,
        _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Packages.Request.Update
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) {
        _ = try await self.contract.orders.packages.update(orderId: self.orderId, packageId: self.packageId, headers, request)
    }

    public func updateReply(
        _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Packages.Request.UpdateHeaders,
        _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Packages.Request.Update
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Packages.Reply.UpdateHeaders, HTTP.Reply.Nothing>
    {
        try await self.contract.orders.packages.update(orderId: self.orderId, packageId: self.packageId, headers, request)
    }
}
