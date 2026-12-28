public import Amazon_Selling_Partner_Feeds_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Feeds.Path {
    public struct Documents: Sendable {
        package let contract: AmazonSellingPartnerFeedsContracts.API
    }
}

extension Amazon.SellingPartner.Feeds.Path {
    public var documents: Amazon.SellingPartner.Feeds.Path.Documents { .init(contract: contract) }
}

extension Amazon.SellingPartner.Feeds.Path.Documents {
    public func create(contentType: String) async throws(Amazon.SellingPartner.Feeds.Failure) -> Amazon.SellingPartner.Feeds.CreateFeedDocumentResponse {
        try await self.contract.documents.create(AmazonSellingPartnerFeedsContracts.API.Documents.Request.Create(contentType: contentType)).body
    }

    public func createReply(
        contentType: String
    ) async throws(Amazon.SellingPartner.Feeds.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFeedsContracts.API.Documents.Reply.CreateHeaders, Amazon.SellingPartner.Feeds.CreateFeedDocumentResponse>
    {
        try await self.contract.documents.create(AmazonSellingPartnerFeedsContracts.API.Documents.Request.Create(contentType: contentType))
    }
}
