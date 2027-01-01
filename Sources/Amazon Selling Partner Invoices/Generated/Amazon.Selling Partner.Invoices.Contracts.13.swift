public import Amazon_Selling_Partner_Invoices_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Invoices.Path {
    public struct Document: Sendable {
        package let contract: AmazonSellingPartnerInvoicesContracts.API
        package let invoicesDocumentId: String
    }
}

extension Amazon.`Selling Partner`.Invoices.Path {
    public func document(_ invoicesDocumentId: String) -> Amazon.`Selling Partner`.Invoices.Path.Document { .init(contract: contract, invoicesDocumentId: invoicesDocumentId) }
}

extension Amazon.`Selling Partner`.Invoices.Path.Document {
    public func get(warehouseCode: String? = nil) async throws(Amazon.`Selling Partner`.Invoices.Failure) -> Amazon.`Selling Partner`.Invoices.GetInvoicesDocumentResponse {
        try await self.contract.documents.get(invoicesDocumentId: self.invoicesDocumentId, AmazonSellingPartnerInvoicesContracts.API.Documents.Request.GetQuery(warehouseCode: warehouseCode)).body
    }

    public func getReply(
        warehouseCode: String? = nil
    ) async throws(Amazon.`Selling Partner`.Invoices.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerInvoicesContracts.API.Documents.Reply.GetHeaders, Amazon.`Selling Partner`.Invoices.GetInvoicesDocumentResponse>
    {
        try await self.contract.documents.get(invoicesDocumentId: self.invoicesDocumentId, AmazonSellingPartnerInvoicesContracts.API.Documents.Request.GetQuery(warehouseCode: warehouseCode))
    }
}
