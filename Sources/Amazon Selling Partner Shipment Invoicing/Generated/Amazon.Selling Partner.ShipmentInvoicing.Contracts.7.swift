public import Amazon_Selling_Partner_Shipment_Invoicing_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ShipmentInvoicing.Path {
    public struct Shipment: Sendable {
        package let contract: AmazonSellingPartnerShipmentInvoicingContracts.API
        package let shipmentId: String
    }
}

extension Amazon.`Selling Partner`.ShipmentInvoicing.Path {
    public func shipment(_ shipmentId: String) -> Amazon.`Selling Partner`.ShipmentInvoicing.Path.Shipment { .init(contract: contract, shipmentId: shipmentId) }
}

extension Amazon.`Selling Partner`.ShipmentInvoicing.Path.Shipment {
    public func get() async throws(Amazon.`Selling Partner`.ShipmentInvoicing.Failure) -> Amazon.`Selling Partner`.ShipmentInvoicing.GetShipmentDetailsResponse {
        try await self.contract.shipments.get(shipmentId: self.shipmentId).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.ShipmentInvoicing.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Reply.GetHeaders, Amazon.`Selling Partner`.ShipmentInvoicing.GetShipmentDetailsResponse>
    {
        try await self.contract.shipments.get(shipmentId: self.shipmentId)
    }
}
