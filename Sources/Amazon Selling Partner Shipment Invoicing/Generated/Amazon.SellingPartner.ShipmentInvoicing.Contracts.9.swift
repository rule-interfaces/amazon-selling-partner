public import Amazon_Selling_Partner_Shipment_Invoicing_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.ShipmentInvoicing.Path.Shipment.Invoice {
    public struct Status: Sendable {
        package let contract: AmazonSellingPartnerShipmentInvoicingContracts.API
        package let shipmentId: String
    }
}

extension Amazon.SellingPartner.ShipmentInvoicing.Path.Shipment.Invoice {
    public var status: Amazon.SellingPartner.ShipmentInvoicing.Path.Shipment.Invoice.Status { .init(contract: contract, shipmentId: shipmentId) }
}

extension Amazon.SellingPartner.ShipmentInvoicing.Path.Shipment.Invoice.Status {
    public func get() async throws(Amazon.SellingPartner.ShipmentInvoicing.Failure) -> Amazon.SellingPartner.ShipmentInvoicing.GetInvoiceStatusResponse {
        try await self.contract.shipments.invoice.status.get(shipmentId: self.shipmentId).body
    }

    public func getReply() async throws(Amazon.SellingPartner.ShipmentInvoicing.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Status.Reply.GetHeaders, Amazon.SellingPartner.ShipmentInvoicing.GetInvoiceStatusResponse>
    {
        try await self.contract.shipments.invoice.status.get(shipmentId: self.shipmentId)
    }
}
