public import Amazon_Selling_Partner_Delivery_Shipment_Invoicing_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_4648

extension Amazon.SellingPartner.DeliveryShipmentInvoicing.Path {
    public struct Invoice: Sendable {
        package let contract: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API
    }
}

extension Amazon.SellingPartner.DeliveryShipmentInvoicing.Path {
    public var invoice: Amazon.SellingPartner.DeliveryShipmentInvoicing.Path.Invoice { .init(contract: contract) }
}

extension Amazon.SellingPartner.DeliveryShipmentInvoicing.Path.Invoice {
    public func submit(
        invoiceContent: IETF.RFC.`4648`.Base64.Bytes,
        marketplaceId: String,
        contentMd5Value: String,
        programType: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit.ProgramType,
        orderId: String? = nil,
        shipmentId: String? = nil
    ) async throws(Amazon.SellingPartner.DeliveryShipmentInvoicing.Failure) -> Amazon.SellingPartner.DeliveryShipmentInvoicing.SubmitInvoiceResponse {
        try await self.contract.invoice.submit(
            AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.SubmitQuery(orderId: orderId, shipmentId: shipmentId),
            AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit(
                invoiceContent: invoiceContent,
                marketplaceId: marketplaceId,
                contentMd5Value: contentMd5Value,
                programType: programType
            )
        ).body
    }

    public func submitReply(
        invoiceContent: IETF.RFC.`4648`.Base64.Bytes,
        marketplaceId: String,
        contentMd5Value: String,
        programType: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit.ProgramType,
        orderId: String? = nil,
        shipmentId: String? = nil
    ) async throws(Amazon.SellingPartner.DeliveryShipmentInvoicing.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Reply.SubmitHeaders, Amazon.SellingPartner.DeliveryShipmentInvoicing.SubmitInvoiceResponse>
    {
        try await self.contract.invoice.submit(
            AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.SubmitQuery(orderId: orderId, shipmentId: shipmentId),
            AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit(
                invoiceContent: invoiceContent,
                marketplaceId: marketplaceId,
                contentMd5Value: contentMd5Value,
                programType: programType
            )
        )
    }
}
