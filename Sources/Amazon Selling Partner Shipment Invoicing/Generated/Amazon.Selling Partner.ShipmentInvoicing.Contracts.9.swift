public import Amazon_Selling_Partner_Shipment_Invoicing_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ShipmentInvoicing.Path.Shipment.Invoice {
    public struct Status: Sendable {
        package let contract: AmazonSellingPartnerShipmentInvoicingContracts.API
        package let shipmentId: String
    }
}

extension Amazon.`Selling Partner`.ShipmentInvoicing.Path.Shipment.Invoice {
    public var status: Amazon.`Selling Partner`.ShipmentInvoicing.Path.Shipment.Invoice.Status { .init(contract: contract, shipmentId: shipmentId) }
}

extension Amazon.`Selling Partner`.ShipmentInvoicing.Path.Shipment.Invoice.Status {
    public func get() async throws(Amazon.`Selling Partner`.ShipmentInvoicing.Failure) -> Amazon.`Selling Partner`.ShipmentInvoicing.GetInvoiceStatusResponse {
        try await self.contract.shipments.invoice.status.get(shipmentId: self.shipmentId).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.ShipmentInvoicing.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Status.Reply.GetHeaders, Amazon.`Selling Partner`.ShipmentInvoicing.GetInvoiceStatusResponse>
    {
        try await self.contract.shipments.invoice.status.get(shipmentId: self.shipmentId)
    }
}
