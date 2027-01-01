public import Amazon_Selling_Partner_Feeds_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Feeds.Path {
    public struct Documents: Sendable {
        package let contract: AmazonSellingPartnerFeedsContracts.API
    }
}

extension Amazon.`Selling Partner`.Feeds.Path {
    public var documents: Amazon.`Selling Partner`.Feeds.Path.Documents { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Feeds.Path.Documents {
    public func create(contentType: String) async throws(Amazon.`Selling Partner`.Feeds.Failure) -> Amazon.`Selling Partner`.Feeds.CreateFeedDocumentResponse {
        try await self.contract.documents.create(AmazonSellingPartnerFeedsContracts.API.Documents.Request.Create(contentType: contentType)).body
    }

    public func createReply(
        contentType: String
    ) async throws(Amazon.`Selling Partner`.Feeds.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFeedsContracts.API.Documents.Reply.CreateHeaders, Amazon.`Selling Partner`.Feeds.CreateFeedDocumentResponse>
    {
        try await self.contract.documents.create(AmazonSellingPartnerFeedsContracts.API.Documents.Request.Create(contentType: contentType))
    }
}
