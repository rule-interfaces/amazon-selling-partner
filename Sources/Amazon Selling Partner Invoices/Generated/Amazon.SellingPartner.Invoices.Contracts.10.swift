public import Amazon_Selling_Partner_Invoices_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.Invoices.Path {
    public struct Exports: Sendable {
        package let contract: AmazonSellingPartnerInvoicesContracts.API
    }
}

extension Amazon.SellingPartner.Invoices.Path {
    public var exports: Amazon.SellingPartner.Invoices.Path.Exports { .init(contract: contract) }
}

extension Amazon.SellingPartner.Invoices.Path.Exports {
    public func list(
        marketplaceId: String,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil,
        pageSize: Int64? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        status: AmazonSellingPartnerInvoicesContracts.API.Exports.Request.ListQuery.Status? = nil,
        warehouseCode: String? = nil
    ) async throws(Amazon.SellingPartner.Invoices.Failure) -> Amazon.SellingPartner.Invoices.GetInvoicesExportsResponse {
        try await self.contract.exports.list(
            AmazonSellingPartnerInvoicesContracts.API.Exports.Request.ListQuery(
                marketplaceId: marketplaceId,
                dateStart: dateStart,
                nextToken: nextToken,
                pageSize: pageSize,
                dateEnd: dateEnd,
                status: status,
                warehouseCode: warehouseCode
            )
        ).body
    }

    public func create(
        marketplaceId: String,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        externalInvoiceId: String? = nil,
        fileFormat: String? = nil,
        invoiceType: String? = nil,
        series: String? = nil,
        statuses: [String]? = nil,
        transactionIdentifier: Amazon.SellingPartner.Invoices.TransactionIdentifier? = nil,
        transactionType: String? = nil,
        warehouseCode: String? = nil
    ) async throws(Amazon.SellingPartner.Invoices.Failure) -> Amazon.SellingPartner.Invoices.ExportInvoicesResponse {
        try await self.contract.exports.create(
            AmazonSellingPartnerInvoicesContracts.API.Exports.Request.Create(
                marketplaceId: marketplaceId,
                dateEnd: dateEnd,
                dateStart: dateStart,
                externalInvoiceId: externalInvoiceId,
                fileFormat: fileFormat,
                invoiceType: invoiceType,
                series: series,
                statuses: statuses,
                transactionIdentifier: transactionIdentifier,
                transactionType: transactionType,
                warehouseCode: warehouseCode
            )
        ).body
    }

    public func listReply(
        marketplaceId: String,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil,
        pageSize: Int64? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        status: AmazonSellingPartnerInvoicesContracts.API.Exports.Request.ListQuery.Status? = nil,
        warehouseCode: String? = nil
    ) async throws(Amazon.SellingPartner.Invoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.ListHeaders, Amazon.SellingPartner.Invoices.GetInvoicesExportsResponse>
    {
        try await self.contract.exports.list(
            AmazonSellingPartnerInvoicesContracts.API.Exports.Request.ListQuery(
                marketplaceId: marketplaceId,
                dateStart: dateStart,
                nextToken: nextToken,
                pageSize: pageSize,
                dateEnd: dateEnd,
                status: status,
                warehouseCode: warehouseCode
            )
        )
    }

    public func createReply(
        marketplaceId: String,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        externalInvoiceId: String? = nil,
        fileFormat: String? = nil,
        invoiceType: String? = nil,
        series: String? = nil,
        statuses: [String]? = nil,
        transactionIdentifier: Amazon.SellingPartner.Invoices.TransactionIdentifier? = nil,
        transactionType: String? = nil,
        warehouseCode: String? = nil
    ) async throws(Amazon.SellingPartner.Invoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.Exports.Reply.CreateHeaders, Amazon.SellingPartner.Invoices.ExportInvoicesResponse>
    {
        try await self.contract.exports.create(
            AmazonSellingPartnerInvoicesContracts.API.Exports.Request.Create(
                marketplaceId: marketplaceId,
                dateEnd: dateEnd,
                dateStart: dateStart,
                externalInvoiceId: externalInvoiceId,
                fileFormat: fileFormat,
                invoiceType: invoiceType,
                series: series,
                statuses: statuses,
                transactionIdentifier: transactionIdentifier,
                transactionType: transactionType,
                warehouseCode: warehouseCode
            )
        )
    }
}
