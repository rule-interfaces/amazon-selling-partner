public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_V1_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Path {
    public struct ShipmentConfirmations: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Path {
    public var shipmentConfirmations: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Path.ShipmentConfirmations { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Path.ShipmentConfirmations {
    public func submit(
        shipmentConfirmations: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShipmentConfirmation]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.SubmitShipmentConfirmationsResponse {
        try await self.contract.shipmentConfirmations.submit(
            AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations.Request.Submit(shipmentConfirmations: shipmentConfirmations)
        ).body
    }

    public func submitReply(
        shipmentConfirmations: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShipmentConfirmation]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations.Reply.SubmitHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.SubmitShipmentConfirmationsResponse
        >
    {
        try await self.contract.shipmentConfirmations.submit(
            AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations.Request.Submit(shipmentConfirmations: shipmentConfirmations)
        )
    }
}
