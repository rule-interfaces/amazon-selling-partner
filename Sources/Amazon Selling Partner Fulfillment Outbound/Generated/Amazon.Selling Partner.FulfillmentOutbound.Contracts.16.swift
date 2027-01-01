public import Amazon_Selling_Partner_Fulfillment_Outbound_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path.Order {
    public struct Package: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundContracts.API
        package let orderId: String
        package let packageId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path.Order {
    public func package(_ packageId: String) -> Amazon.`Selling Partner`.FulfillmentOutbound.Path.Order.Package { .init(contract: contract, orderId: orderId, packageId: packageId) }
}

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path.Order.Package {
    public func update(
        status: String,
        deliveryTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        tracking: Amazon.`Selling Partner`.FulfillmentOutbound.Tracking? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutbound.Failure) {
        _ = try await self.contract.orders.packages.update(
            orderId: self.orderId,
            packageId: self.packageId,
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Packages.Request.UpdateHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Packages.Request.Update(status: status, deliveryTime: deliveryTime, tracking: tracking)
        )
    }

    public func updateReply(
        status: String,
        deliveryTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        tracking: Amazon.`Selling Partner`.FulfillmentOutbound.Tracking? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Packages.Reply.UpdateHeaders, HTTP.Reply.Nothing>
    {
        try await self.contract.orders.packages.update(
            orderId: self.orderId,
            packageId: self.packageId,
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Packages.Request.UpdateHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Packages.Request.Update(status: status, deliveryTime: deliveryTime, tracking: tracking)
        )
    }
}
