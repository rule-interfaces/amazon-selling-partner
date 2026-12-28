public import Amazon_Selling_Partner_Vendor_Shipments_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorShipments.Path {
    public struct ShipmentConfirmations: Sendable {
        package let contract: AmazonSellingPartnerVendorShipmentsContracts.API
    }
}

extension Amazon.SellingPartner.VendorShipments.Path {
    public var shipmentConfirmations: Amazon.SellingPartner.VendorShipments.Path.ShipmentConfirmations { .init(contract: contract) }
}

extension Amazon.SellingPartner.VendorShipments.Path.ShipmentConfirmations {
    public func submit(
        shipmentConfirmations: [Amazon.SellingPartner.VendorShipments.ShipmentConfirmation]? = nil
    ) async throws(Amazon.SellingPartner.VendorShipments.Failure) -> Amazon.SellingPartner.VendorShipments.SubmitShipmentConfirmationsResponse {
        try await self.contract.shipmentConfirmations.submit(AmazonSellingPartnerVendorShipmentsContracts.API.ShipmentConfirmations.Request.Submit(shipmentConfirmations: shipmentConfirmations)).body
    }

    public func submitReply(
        shipmentConfirmations: [Amazon.SellingPartner.VendorShipments.ShipmentConfirmation]? = nil
    ) async throws(Amazon.SellingPartner.VendorShipments.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorShipmentsContracts.API.ShipmentConfirmations.Reply.SubmitHeaders, Amazon.SellingPartner.VendorShipments.SubmitShipmentConfirmationsResponse>
    {
        try await self.contract.shipmentConfirmations.submit(AmazonSellingPartnerVendorShipmentsContracts.API.ShipmentConfirmations.Request.Submit(shipmentConfirmations: shipmentConfirmations))
    }
}
