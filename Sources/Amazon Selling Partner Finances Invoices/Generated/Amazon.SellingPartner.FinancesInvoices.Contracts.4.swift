public import Amazon_Selling_Partner_Finances_Invoices_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.FinancesInvoices.Path {
    public struct Invoices: Sendable {
        package let contract: AmazonSellingPartnerFinancesInvoicesContracts.API
    }
}

extension Amazon.SellingPartner.FinancesInvoices.Path {
    public var invoices: Amazon.SellingPartner.FinancesInvoices.Path.Invoices { .init(contract: contract) }
}

extension Amazon.SellingPartner.FinancesInvoices.Path.Invoices {
    public func list(
        marketplaceId: String,
        nextToken: String? = nil,
        fromIssueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        toIssueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        invoicesModifiedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.SellingPartner.FinancesInvoices.Failure) -> Amazon.SellingPartner.FinancesInvoices.GetInvoicesResponse {
        try await self.contract.invoices.list(
            AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Request.ListQuery(
                marketplaceId: marketplaceId,
                nextToken: nextToken,
                fromIssueDate: fromIssueDate,
                toIssueDate: toIssueDate,
                invoicesModifiedAfter: invoicesModifiedAfter
            )
        ).body
    }

    public func listReply(
        marketplaceId: String,
        nextToken: String? = nil,
        fromIssueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        toIssueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        invoicesModifiedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.SellingPartner.FinancesInvoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Reply.ListHeaders, Amazon.SellingPartner.FinancesInvoices.GetInvoicesResponse>
    {
        try await self.contract.invoices.list(
            AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Request.ListQuery(
                marketplaceId: marketplaceId,
                nextToken: nextToken,
                fromIssueDate: fromIssueDate,
                toIssueDate: toIssueDate,
                invoicesModifiedAfter: invoicesModifiedAfter
            )
        )
    }
}
