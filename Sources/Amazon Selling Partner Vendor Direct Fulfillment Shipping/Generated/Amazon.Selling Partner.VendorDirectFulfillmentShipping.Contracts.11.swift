public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path {
    public struct ShipmentStatusUpdates: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path {
    public var shipmentStatusUpdates: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path.ShipmentStatusUpdates { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path.ShipmentStatusUpdates {
    public func submit(
        shipmentStatusUpdates: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShipmentStatusUpdate]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.TransactionReference {
        try await self.contract.shipmentStatusUpdates.submit(
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentStatusUpdates.Request.Submit(shipmentStatusUpdates: shipmentStatusUpdates)
        ).body
    }

    public func submitReply(
        shipmentStatusUpdates: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShipmentStatusUpdate]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentStatusUpdates.Reply.SubmitHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.TransactionReference
        >
    {
        try await self.contract.shipmentStatusUpdates.submit(
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentStatusUpdates.Request.Submit(shipmentStatusUpdates: shipmentStatusUpdates)
        )
    }
}
