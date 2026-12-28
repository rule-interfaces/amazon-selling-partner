public import Amazon_Selling_Partner_Delivery_Shipment_Invoicing_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.DeliveryShipmentInvoicing.Path.Invoice {
    public struct Status: Sendable {
        package let contract: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API
    }
}

extension Amazon.SellingPartner.DeliveryShipmentInvoicing.Path.Invoice {
    public var status: Amazon.SellingPartner.DeliveryShipmentInvoicing.Path.Invoice.Status { .init(contract: contract) }
}

extension Amazon.SellingPartner.DeliveryShipmentInvoicing.Path.Invoice.Status {
    public func get(
        marketplaceId: String,
        programType: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Request.GetQuery.ProgramType,
        orderId: String? = nil,
        shipmentId: String? = nil,
        invoiceId: String? = nil
    ) async throws(Amazon.SellingPartner.DeliveryShipmentInvoicing.Failure) -> Amazon.SellingPartner.DeliveryShipmentInvoicing.GetInvoiceStatusResponse {
        try await self.contract.invoice.status.get(
            AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Request.GetQuery(
                marketplaceId: marketplaceId,
                programType: programType,
                orderId: orderId,
                shipmentId: shipmentId,
                invoiceId: invoiceId
            )
        ).body
    }

    public func getReply(
        marketplaceId: String,
        programType: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Request.GetQuery.ProgramType,
        orderId: String? = nil,
        shipmentId: String? = nil,
        invoiceId: String? = nil
    ) async throws(Amazon.SellingPartner.DeliveryShipmentInvoicing.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Reply.GetHeaders, Amazon.SellingPartner.DeliveryShipmentInvoicing.GetInvoiceStatusResponse>
    {
        try await self.contract.invoice.status.get(
            AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Request.GetQuery(
                marketplaceId: marketplaceId,
                programType: programType,
                orderId: orderId,
                shipmentId: shipmentId,
                invoiceId: invoiceId
            )
        )
    }
}
