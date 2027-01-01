public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path {
    public struct ShipmentConfirmations: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path {
    public var shipmentConfirmations: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path.ShipmentConfirmations { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Path.ShipmentConfirmations {
    public func submit(
        shipmentConfirmations: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShipmentConfirmation]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.TransactionReference {
        try await self.contract.shipmentConfirmations.submit(
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentConfirmations.Request.Submit(shipmentConfirmations: shipmentConfirmations)
        ).body
    }

    public func submitReply(
        shipmentConfirmations: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShipmentConfirmation]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentConfirmations.Reply.SubmitHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.TransactionReference
        >
    {
        try await self.contract.shipmentConfirmations.submit(
            AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentConfirmations.Request.Submit(shipmentConfirmations: shipmentConfirmations)
        )
    }
}
