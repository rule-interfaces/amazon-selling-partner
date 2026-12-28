public import Amazon_Selling_Partner_Finances_Invoices_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FinancesInvoices.Path {
    public struct Invoice: Sendable {
        package let contract: AmazonSellingPartnerFinancesInvoicesContracts.API
        package let invoiceIdentifier: String
    }
}

extension Amazon.SellingPartner.FinancesInvoices.Path {
    public func invoice(_ invoiceIdentifier: String) -> Amazon.SellingPartner.FinancesInvoices.Path.Invoice { .init(contract: contract, invoiceIdentifier: invoiceIdentifier) }
}

extension Amazon.SellingPartner.FinancesInvoices.Path.Invoice {
    public func get(
        marketplaceId: String,
        nextTokenForLineItems: String? = nil
    ) async throws(Amazon.SellingPartner.FinancesInvoices.Failure) -> Amazon.SellingPartner.FinancesInvoices.GetInvoiceResponse {
        try await self.contract.invoices.get(
            invoiceIdentifier: self.invoiceIdentifier,
            AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Request.GetQuery(marketplaceId: marketplaceId, nextTokenForLineItems: nextTokenForLineItems)
        ).body
    }

    public func getReply(
        marketplaceId: String,
        nextTokenForLineItems: String? = nil
    ) async throws(Amazon.SellingPartner.FinancesInvoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Reply.GetHeaders, Amazon.SellingPartner.FinancesInvoices.GetInvoiceResponse>
    {
        try await self.contract.invoices.get(
            invoiceIdentifier: self.invoiceIdentifier,
            AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Request.GetQuery(marketplaceId: marketplaceId, nextTokenForLineItems: nextTokenForLineItems)
        )
    }
}
