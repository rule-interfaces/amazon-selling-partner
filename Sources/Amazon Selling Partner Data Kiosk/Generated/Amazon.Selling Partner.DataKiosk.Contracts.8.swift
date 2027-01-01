public import Amazon_Selling_Partner_Data_Kiosk_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.DataKiosk.Path {
    public struct Document: Sendable {
        package let contract: AmazonSellingPartnerDataKioskContracts.API
        package let documentId: String
    }
}

extension Amazon.`Selling Partner`.DataKiosk.Path {
    public func document(_ documentId: String) -> Amazon.`Selling Partner`.DataKiosk.Path.Document { .init(contract: contract, documentId: documentId) }
}

extension Amazon.`Selling Partner`.DataKiosk.Path.Document {
    public func get() async throws(Amazon.`Selling Partner`.DataKiosk.Failure) -> Amazon.`Selling Partner`.DataKiosk.GetDocumentResponse {
        try await self.contract.documents.get(documentId: self.documentId).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.DataKiosk.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerDataKioskContracts.API.Documents.Reply.GetHeaders, Amazon.`Selling Partner`.DataKiosk.GetDocumentResponse>
    {
        try await self.contract.documents.get(documentId: self.documentId)
    }
}
