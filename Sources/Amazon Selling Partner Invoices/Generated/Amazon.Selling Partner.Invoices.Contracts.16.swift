public import Amazon_Selling_Partner_Invoices_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Invoices.Path {
    public struct Invoice: Sendable {
        package let contract: AmazonSellingPartnerInvoicesContracts.API
        package let invoiceId: String
    }
}

extension Amazon.`Selling Partner`.Invoices.Path {
    public func invoice(_ invoiceId: String) -> Amazon.`Selling Partner`.Invoices.Path.Invoice { .init(contract: contract, invoiceId: invoiceId) }
}

extension Amazon.`Selling Partner`.Invoices.Path.Invoice {
    public func get(marketplaceId: String, warehouseCode: String? = nil) async throws(Amazon.`Selling Partner`.Invoices.Failure) -> Amazon.`Selling Partner`.Invoices.GetInvoiceResponse {
        try await self.contract.invoices.get(
            invoiceId: self.invoiceId,
            AmazonSellingPartnerInvoicesContracts.API.Invoices.Request.GetQuery(marketplaceId: marketplaceId, warehouseCode: warehouseCode)
        ).body
    }

    public func getReply(
        marketplaceId: String,
        warehouseCode: String? = nil
    ) async throws(Amazon.`Selling Partner`.Invoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.Invoices.Reply.GetHeaders, Amazon.`Selling Partner`.Invoices.GetInvoiceResponse>
    {
        try await self.contract.invoices.get(invoiceId: self.invoiceId, AmazonSellingPartnerInvoicesContracts.API.Invoices.Request.GetQuery(marketplaceId: marketplaceId, warehouseCode: warehouseCode))
    }
}
