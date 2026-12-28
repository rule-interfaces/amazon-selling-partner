public import Amazon_Selling_Partner_Delivery_Shipment_Invoicing_Types
public import HTTP
public import HTTP_Router_Reply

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
        _ query: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.SubmitQuery,
        _ request: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit
    ) async throws(Amazon.SellingPartner.DeliveryShipmentInvoicing.Failure) -> Amazon.SellingPartner.DeliveryShipmentInvoicing.SubmitInvoiceResponse {
        try await self.contract.invoice.submit(query, request).body
    }

    public func submitReply(
        _ query: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.SubmitQuery,
        _ request: AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Request.Submit
    ) async throws(Amazon.SellingPartner.DeliveryShipmentInvoicing.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Reply.SubmitHeaders, Amazon.SellingPartner.DeliveryShipmentInvoicing.SubmitInvoiceResponse>
    {
        try await self.contract.invoice.submit(query, request)
    }
}
