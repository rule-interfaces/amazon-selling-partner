public import Amazon_Selling_Partner_Invoices_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Invoices.Path {
    public struct Document: Sendable {
        package let contract: AmazonSellingPartnerInvoicesContracts.API
        package let invoicesDocumentId: String
    }
}

extension Amazon.SellingPartner.Invoices.Path {
    public func document(_ invoicesDocumentId: String) -> Amazon.SellingPartner.Invoices.Path.Document { .init(contract: contract, invoicesDocumentId: invoicesDocumentId) }
}

extension Amazon.SellingPartner.Invoices.Path.Document {
    public func get(warehouseCode: String? = nil) async throws(Amazon.SellingPartner.Invoices.Failure) -> Amazon.SellingPartner.Invoices.GetInvoicesDocumentResponse {
        try await self.contract.documents.get(invoicesDocumentId: self.invoicesDocumentId, AmazonSellingPartnerInvoicesContracts.API.Documents.Request.GetQuery(warehouseCode: warehouseCode)).body
    }

    public func getReply(
        warehouseCode: String? = nil
    ) async throws(Amazon.SellingPartner.Invoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.Documents.Reply.GetHeaders, Amazon.SellingPartner.Invoices.GetInvoicesDocumentResponse>
    {
        try await self.contract.documents.get(invoicesDocumentId: self.invoicesDocumentId, AmazonSellingPartnerInvoicesContracts.API.Documents.Request.GetQuery(warehouseCode: warehouseCode))
    }
}
