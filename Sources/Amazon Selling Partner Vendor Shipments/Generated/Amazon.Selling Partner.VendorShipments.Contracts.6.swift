public import Amazon_Selling_Partner_Vendor_Shipments_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorShipments.Path {
    public struct ShipmentConfirmations: Sendable {
        package let contract: AmazonSellingPartnerVendorShipmentsContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorShipments.Path {
    public var shipmentConfirmations: Amazon.`Selling Partner`.VendorShipments.Path.ShipmentConfirmations { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorShipments.Path.ShipmentConfirmations {
    public func submit(
        shipmentConfirmations: [Amazon.`Selling Partner`.VendorShipments.ShipmentConfirmation]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorShipments.Failure) -> Amazon.`Selling Partner`.VendorShipments.SubmitShipmentConfirmationsResponse {
        try await self.contract.shipmentConfirmations.submit(AmazonSellingPartnerVendorShipmentsContracts.API.ShipmentConfirmations.Request.Submit(shipmentConfirmations: shipmentConfirmations)).body
    }

    public func submitReply(
        shipmentConfirmations: [Amazon.`Selling Partner`.VendorShipments.ShipmentConfirmation]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorShipments.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorShipmentsContracts.API.ShipmentConfirmations.Reply.SubmitHeaders, Amazon.`Selling Partner`.VendorShipments.SubmitShipmentConfirmationsResponse>
    {
        try await self.contract.shipmentConfirmations.submit(AmazonSellingPartnerVendorShipmentsContracts.API.ShipmentConfirmations.Request.Submit(shipmentConfirmations: shipmentConfirmations))
    }
}
