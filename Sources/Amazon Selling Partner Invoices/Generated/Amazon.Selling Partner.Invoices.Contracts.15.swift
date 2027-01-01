public import Amazon_Selling_Partner_Invoices_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Invoices.Path {
    public struct GovernmentInvoiceRequest: Sendable {
        package let contract: AmazonSellingPartnerInvoicesContracts.API
        package let shipmentId: String
    }
}

extension Amazon.`Selling Partner`.Invoices.Path {
    public func governmentInvoiceRequest(_ shipmentId: String) -> Amazon.`Selling Partner`.Invoices.Path.GovernmentInvoiceRequest { .init(contract: contract, shipmentId: shipmentId) }
}

extension Amazon.`Selling Partner`.Invoices.Path.GovernmentInvoiceRequest {
    public func get(
        marketplaceId: String,
        transactionType: String,
        invoiceType: String,
        inboundPlanId: String? = nil,
        fileFormat: String? = nil
    ) async throws(Amazon.`Selling Partner`.Invoices.Failure) -> Amazon.`Selling Partner`.Invoices.GovtInvoiceDocumentResponse {
        try await self.contract.governmentInvoiceRequests.get(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Request.GetShipmentIdQuery(
                marketplaceId: marketplaceId,
                transactionType: transactionType,
                invoiceType: invoiceType,
                inboundPlanId: inboundPlanId,
                fileFormat: fileFormat
            )
        ).body
    }

    public func getReply(
        marketplaceId: String,
        transactionType: String,
        invoiceType: String,
        inboundPlanId: String? = nil,
        fileFormat: String? = nil
    ) async throws(Amazon.`Selling Partner`.Invoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.GetShipmentIdHeaders, Amazon.`Selling Partner`.Invoices.GovtInvoiceDocumentResponse>
    {
        try await self.contract.governmentInvoiceRequests.get(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Request.GetShipmentIdQuery(
                marketplaceId: marketplaceId,
                transactionType: transactionType,
                invoiceType: invoiceType,
                inboundPlanId: inboundPlanId,
                fileFormat: fileFormat
            )
        )
    }
}
