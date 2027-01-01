public import Amazon_Selling_Partner_Invoices_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.Invoices.Path {
    public struct Invoices: Sendable {
        package let contract: AmazonSellingPartnerInvoicesContracts.API
    }
}

extension Amazon.`Selling Partner`.Invoices.Path {
    public var invoices: Amazon.`Selling Partner`.Invoices.Path.Invoices { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Invoices.Path.Invoices {
    public func list(
        marketplaceId: String,
        transactionIdentifierName: String? = nil,
        pageSize: Int64? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        transactionType: String? = nil,
        transactionIdentifierId: String? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        series: String? = nil,
        nextToken: String? = nil,
        sortOrder: AmazonSellingPartnerInvoicesContracts.API.Invoices.Request.ListQuery.SortOrder? = nil,
        invoiceType: String? = nil,
        statuses: Amazon.`Selling Partner`.Invoices.Joined<String>? = nil,
        externalInvoiceId: String? = nil,
        sortBy: String? = nil,
        warehouseCode: String? = nil
    ) async throws(Amazon.`Selling Partner`.Invoices.Failure) -> Amazon.`Selling Partner`.Invoices.GetInvoicesResponse {
        try await self.contract.invoices.list(
            AmazonSellingPartnerInvoicesContracts.API.Invoices.Request.ListQuery(
                marketplaceId: marketplaceId,
                transactionIdentifierName: transactionIdentifierName,
                pageSize: pageSize,
                dateEnd: dateEnd,
                transactionType: transactionType,
                transactionIdentifierId: transactionIdentifierId,
                dateStart: dateStart,
                series: series,
                nextToken: nextToken,
                sortOrder: sortOrder,
                invoiceType: invoiceType,
                statuses: statuses,
                externalInvoiceId: externalInvoiceId,
                sortBy: sortBy,
                warehouseCode: warehouseCode
            )
        ).body
    }

    public func listReply(
        marketplaceId: String,
        transactionIdentifierName: String? = nil,
        pageSize: Int64? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        transactionType: String? = nil,
        transactionIdentifierId: String? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        series: String? = nil,
        nextToken: String? = nil,
        sortOrder: AmazonSellingPartnerInvoicesContracts.API.Invoices.Request.ListQuery.SortOrder? = nil,
        invoiceType: String? = nil,
        statuses: Amazon.`Selling Partner`.Invoices.Joined<String>? = nil,
        externalInvoiceId: String? = nil,
        sortBy: String? = nil,
        warehouseCode: String? = nil
    ) async throws(Amazon.`Selling Partner`.Invoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.Invoices.Reply.ListHeaders, Amazon.`Selling Partner`.Invoices.GetInvoicesResponse>
    {
        try await self.contract.invoices.list(
            AmazonSellingPartnerInvoicesContracts.API.Invoices.Request.ListQuery(
                marketplaceId: marketplaceId,
                transactionIdentifierName: transactionIdentifierName,
                pageSize: pageSize,
                dateEnd: dateEnd,
                transactionType: transactionType,
                transactionIdentifierId: transactionIdentifierId,
                dateStart: dateStart,
                series: series,
                nextToken: nextToken,
                sortOrder: sortOrder,
                invoiceType: invoiceType,
                statuses: statuses,
                externalInvoiceId: externalInvoiceId,
                sortBy: sortBy,
                warehouseCode: warehouseCode
            )
        )
    }
}
