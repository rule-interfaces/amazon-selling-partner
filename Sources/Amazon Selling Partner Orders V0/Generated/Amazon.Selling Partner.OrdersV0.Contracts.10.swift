public import Amazon_Selling_Partner_Orders_V0_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.OrdersV0.Path {
    public struct Order: Sendable {
        package let contract: AmazonSellingPartnerOrdersV0Contracts.API
        package let orderId: String
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Path {
    public func order(_ orderId: String) -> Amazon.`Selling Partner`.OrdersV0.Path.Order { .init(contract: contract, orderId: orderId) }
}

extension Amazon.`Selling Partner`.OrdersV0.Path.Order {
    @available(*, deprecated, message: "Amazon removes it on 27 March 2027. Use Orders.")
    public func get() async throws(Amazon.`Selling Partner`.OrdersV0.Failure) -> Amazon.`Selling Partner`.OrdersV0.GetOrderResponse { try await self.contract.orders.get(orderId: self.orderId).body }

    public func updateShipmentStatus(
        marketplaceId: String,
        shipmentStatus: AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.UpdateShipmentStatus.ShipmentStatus,
        orderItems: [AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.UpdateShipmentStatus.OrderItems]? = nil
    ) async throws(Amazon.`Selling Partner`.OrdersV0.Failure) {
        _ = try await self.contract.orders.updateShipmentStatus(
            orderId: self.orderId,
            AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.UpdateShipmentStatus(marketplaceId: marketplaceId, shipmentStatus: shipmentStatus, orderItems: orderItems)
        )
    }

    public func confirmShipment(
        packageDetail: Amazon.`Selling Partner`.OrdersV0.PackageDetail,
        marketplaceId: String,
        codCollectionMethod: String? = nil
    ) async throws(Amazon.`Selling Partner`.OrdersV0.Failure) {
        _ = try await self.contract.orders.confirmShipment(
            orderId: self.orderId,
            AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.ConfirmShipment(packageDetail: packageDetail, marketplaceId: marketplaceId, codCollectionMethod: codCollectionMethod)
        )
    }

    @available(*, deprecated, message: "Amazon removes it on 27 March 2027. Use Orders.")
    public func getReply() async throws(Amazon.`Selling Partner`.OrdersV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.GetHeaders, Amazon.`Selling Partner`.OrdersV0.GetOrderResponse>
    {
        try await self.contract.orders.get(orderId: self.orderId)
    }

    public func updateShipmentStatusReply(
        marketplaceId: String,
        shipmentStatus: AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.UpdateShipmentStatus.ShipmentStatus,
        orderItems: [AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.UpdateShipmentStatus.OrderItems]? = nil
    ) async throws(Amazon.`Selling Partner`.OrdersV0.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.UpdateShipmentStatusHeaders, HTTP.Reply.Nothing> {
        try await self.contract.orders.updateShipmentStatus(
            orderId: self.orderId,
            AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.UpdateShipmentStatus(marketplaceId: marketplaceId, shipmentStatus: shipmentStatus, orderItems: orderItems)
        )
    }

    public func confirmShipmentReply(
        packageDetail: Amazon.`Selling Partner`.OrdersV0.PackageDetail,
        marketplaceId: String,
        codCollectionMethod: String? = nil
    ) async throws(Amazon.`Selling Partner`.OrdersV0.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerOrdersV0Contracts.API.Orders.Reply.ConfirmShipmentHeaders, HTTP.Reply.Nothing> {
        try await self.contract.orders.confirmShipment(
            orderId: self.orderId,
            AmazonSellingPartnerOrdersV0Contracts.API.Orders.Request.ConfirmShipment(packageDetail: packageDetail, marketplaceId: marketplaceId, codCollectionMethod: codCollectionMethod)
        )
    }
}
