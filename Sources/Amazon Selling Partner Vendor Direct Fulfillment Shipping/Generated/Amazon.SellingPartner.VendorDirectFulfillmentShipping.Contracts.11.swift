public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path {
    public struct ShipmentStatusUpdates: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path {
    public var shipmentStatusUpdates: Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path.ShipmentStatusUpdates { .init(contract: contract) }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path.ShipmentStatusUpdates {
    public func submit(
        shipmentStatusUpdates: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.ShipmentStatusUpdate]? = nil
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentShipping.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentShipping.TransactionReference {
        try await self.contract.shipmentStatusUpdates.submit(
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentStatusUpdates.Request.Submit(shipmentStatusUpdates: shipmentStatusUpdates)
        ).body
    }

    public func submitReply(
        shipmentStatusUpdates: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.ShipmentStatusUpdate]? = nil
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentShipping.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentStatusUpdates.Reply.SubmitHeaders,
            Amazon.SellingPartner.VendorDirectFulfillmentShipping.TransactionReference
        >
    {
        try await self.contract.shipmentStatusUpdates.submit(
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentStatusUpdates.Request.Submit(shipmentStatusUpdates: shipmentStatusUpdates)
        )
    }
}
