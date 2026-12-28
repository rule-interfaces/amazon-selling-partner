public import Amazon_Selling_Partner_Invoices_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Invoices.Path {
    public struct GovernmentInvoiceRequests: Sendable {
        package let contract: AmazonSellingPartnerInvoicesContracts.API
    }
}

extension Amazon.SellingPartner.Invoices.Path {
    public var governmentInvoiceRequests: Amazon.SellingPartner.Invoices.Path.GovernmentInvoiceRequests { .init(contract: contract) }
}

extension Amazon.SellingPartner.Invoices.Path.GovernmentInvoiceRequests {
    public func get(
        marketplaceId: String,
        transactionType: String,
        shipmentId: String,
        invoiceType: String,
        inboundPlanId: String? = nil
    ) async throws(Amazon.SellingPartner.Invoices.Failure) -> Amazon.SellingPartner.Invoices.GovernmentInvoiceStatusResponse {
        try await self.contract.governmentInvoiceRequests.get(
            AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Request.GetQuery(
                marketplaceId: marketplaceId,
                transactionType: transactionType,
                shipmentId: shipmentId,
                invoiceType: invoiceType,
                inboundPlanId: inboundPlanId
            )
        ).body
    }

    public func create(
        invoiceType: String,
        marketplaceId: String,
        shipmentId: String,
        transactionType: String,
        contexts: [Amazon.SellingPartner.Invoices.CarrierDetailsContext]? = nil,
        inboundPlanId: String? = nil
    ) async throws(Amazon.SellingPartner.Invoices.Failure) {
        _ = try await self.contract.governmentInvoiceRequests.create(
            AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Request.Create(
                invoiceType: invoiceType,
                marketplaceId: marketplaceId,
                shipmentId: shipmentId,
                transactionType: transactionType,
                contexts: contexts,
                inboundPlanId: inboundPlanId
            )
        )
    }

    public func getReply(
        marketplaceId: String,
        transactionType: String,
        shipmentId: String,
        invoiceType: String,
        inboundPlanId: String? = nil
    ) async throws(Amazon.SellingPartner.Invoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.GetQueryHeaders, Amazon.SellingPartner.Invoices.GovernmentInvoiceStatusResponse>
    {
        try await self.contract.governmentInvoiceRequests.get(
            AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Request.GetQuery(
                marketplaceId: marketplaceId,
                transactionType: transactionType,
                shipmentId: shipmentId,
                invoiceType: invoiceType,
                inboundPlanId: inboundPlanId
            )
        )
    }

    public func createReply(
        invoiceType: String,
        marketplaceId: String,
        shipmentId: String,
        transactionType: String,
        contexts: [Amazon.SellingPartner.Invoices.CarrierDetailsContext]? = nil,
        inboundPlanId: String? = nil
    ) async throws(Amazon.SellingPartner.Invoices.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.governmentInvoiceRequests.create(
            AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Request.Create(
                invoiceType: invoiceType,
                marketplaceId: marketplaceId,
                shipmentId: shipmentId,
                transactionType: transactionType,
                contexts: contexts,
                inboundPlanId: inboundPlanId
            )
        )
    }
}
