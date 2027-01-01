public import Amazon_Selling_Partner_Reports_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Reports.Path {
    public struct Document: Sendable {
        package let contract: AmazonSellingPartnerReportsContracts.API
        package let reportDocumentId: String
    }
}

extension Amazon.`Selling Partner`.Reports.Path {
    public func document(_ reportDocumentId: String) -> Amazon.`Selling Partner`.Reports.Path.Document { .init(contract: contract, reportDocumentId: reportDocumentId) }
}

extension Amazon.`Selling Partner`.Reports.Path.Document {
    public func get(enableContentEncodingUrlHeader: Bool? = nil) async throws(Amazon.`Selling Partner`.Reports.Failure) -> Amazon.`Selling Partner`.Reports.ReportDocument {
        try await self.contract.documents.get(
            reportDocumentId: self.reportDocumentId,
            AmazonSellingPartnerReportsContracts.API.Documents.Request.GetQuery(enableContentEncodingUrlHeader: enableContentEncodingUrlHeader)
        ).body
    }

    public func getReply(
        enableContentEncodingUrlHeader: Bool? = nil
    ) async throws(Amazon.`Selling Partner`.Reports.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Documents.Reply.GetHeaders, Amazon.`Selling Partner`.Reports.ReportDocument>
    {
        try await self.contract.documents.get(
            reportDocumentId: self.reportDocumentId,
            AmazonSellingPartnerReportsContracts.API.Documents.Request.GetQuery(enableContentEncodingUrlHeader: enableContentEncodingUrlHeader)
        )
    }
}
