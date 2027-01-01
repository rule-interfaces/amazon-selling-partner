public import Amazon_Selling_Partner_Shipment_Invoicing_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_4648

extension Amazon.`Selling Partner`.ShipmentInvoicing.Path.Shipment {
    public struct Invoice: Sendable {
        package let contract: AmazonSellingPartnerShipmentInvoicingContracts.API
        package let shipmentId: String
    }
}

extension Amazon.`Selling Partner`.ShipmentInvoicing.Path.Shipment {
    public var invoice: Amazon.`Selling Partner`.ShipmentInvoicing.Path.Shipment.Invoice { .init(contract: contract, shipmentId: shipmentId) }
}

extension Amazon.`Selling Partner`.ShipmentInvoicing.Path.Shipment.Invoice {
    public func submit(
        invoiceContent: IETF.RFC.`4648`.Base64.Bytes,
        contentMd5Value: String,
        marketplaceId: String? = nil
    ) async throws(Amazon.`Selling Partner`.ShipmentInvoicing.Failure) -> Amazon.`Selling Partner`.ShipmentInvoicing.SubmitInvoiceResponse {
        try await self.contract.shipments.invoice.submit(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Request.Submit(invoiceContent: invoiceContent, contentMd5Value: contentMd5Value, marketplaceId: marketplaceId)
        ).body
    }

    public func submitReply(
        invoiceContent: IETF.RFC.`4648`.Base64.Bytes,
        contentMd5Value: String,
        marketplaceId: String? = nil
    ) async throws(Amazon.`Selling Partner`.ShipmentInvoicing.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Reply.SubmitHeaders, Amazon.`Selling Partner`.ShipmentInvoicing.SubmitInvoiceResponse>
    {
        try await self.contract.shipments.invoice.submit(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Request.Submit(invoiceContent: invoiceContent, contentMd5Value: contentMd5Value, marketplaceId: marketplaceId)
        )
    }
}
