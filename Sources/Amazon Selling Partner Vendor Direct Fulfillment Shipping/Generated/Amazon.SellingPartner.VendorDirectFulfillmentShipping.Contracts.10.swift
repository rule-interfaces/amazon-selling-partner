public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path {
    public struct ShipmentConfirmations: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path {
    public var shipmentConfirmations: Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path.ShipmentConfirmations { .init(contract: contract) }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.Path.ShipmentConfirmations {
    public func submit(
        shipmentConfirmations: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.ShipmentConfirmation]? = nil
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentShipping.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentShipping.TransactionReference {
        try await self.contract.shipmentConfirmations.submit(
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentConfirmations.Request.Submit(shipmentConfirmations: shipmentConfirmations)
        ).body
    }

    public func submitReply(
        shipmentConfirmations: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.ShipmentConfirmation]? = nil
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentShipping.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentConfirmations.Reply.SubmitHeaders,
            Amazon.SellingPartner.VendorDirectFulfillmentShipping.TransactionReference
        >
    {
        try await self.contract.shipmentConfirmations.submit(
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentConfirmations.Request.Submit(shipmentConfirmations: shipmentConfirmations)
        )
    }
}
