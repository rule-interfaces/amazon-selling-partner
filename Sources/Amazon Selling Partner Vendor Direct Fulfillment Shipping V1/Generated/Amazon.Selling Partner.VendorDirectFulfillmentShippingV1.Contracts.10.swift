public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_V1_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Path {
    public struct ShipmentStatusUpdates: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Path {
    public var shipmentStatusUpdates: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Path.ShipmentStatusUpdates { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Path.ShipmentStatusUpdates {
    public func submit(
        shipmentStatusUpdates: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShipmentStatusUpdate]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.SubmitShipmentStatusUpdatesResponse {
        try await self.contract.shipmentStatusUpdates.submit(
            AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentStatusUpdates.Request.Submit(shipmentStatusUpdates: shipmentStatusUpdates)
        ).body
    }

    public func submitReply(
        shipmentStatusUpdates: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShipmentStatusUpdate]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentStatusUpdates.Reply.SubmitHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.SubmitShipmentStatusUpdatesResponse
        >
    {
        try await self.contract.shipmentStatusUpdates.submit(
            AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentStatusUpdates.Request.Submit(shipmentStatusUpdates: shipmentStatusUpdates)
        )
    }
}
