public import Amazon_Selling_Partner_Finances_Invoices_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FinancesInvoices.Path {
    public struct Invoice: Sendable {
        package let contract: AmazonSellingPartnerFinancesInvoicesContracts.API
        package let invoiceIdentifier: String
    }
}

extension Amazon.`Selling Partner`.FinancesInvoices.Path {
    public func invoice(_ invoiceIdentifier: String) -> Amazon.`Selling Partner`.FinancesInvoices.Path.Invoice { .init(contract: contract, invoiceIdentifier: invoiceIdentifier) }
}

extension Amazon.`Selling Partner`.FinancesInvoices.Path.Invoice {
    public func get(
        marketplaceId: String,
        nextTokenForLineItems: String? = nil
    ) async throws(Amazon.`Selling Partner`.FinancesInvoices.Failure) -> Amazon.`Selling Partner`.FinancesInvoices.GetInvoiceResponse {
        try await self.contract.invoices.get(
            invoiceIdentifier: self.invoiceIdentifier,
            AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Request.GetQuery(marketplaceId: marketplaceId, nextTokenForLineItems: nextTokenForLineItems)
        ).body
    }

    public func getReply(
        marketplaceId: String,
        nextTokenForLineItems: String? = nil
    ) async throws(Amazon.`Selling Partner`.FinancesInvoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Reply.GetHeaders, Amazon.`Selling Partner`.FinancesInvoices.GetInvoiceResponse>
    {
        try await self.contract.invoices.get(
            invoiceIdentifier: self.invoiceIdentifier,
            AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Request.GetQuery(marketplaceId: marketplaceId, nextTokenForLineItems: nextTokenForLineItems)
        )
    }
}
