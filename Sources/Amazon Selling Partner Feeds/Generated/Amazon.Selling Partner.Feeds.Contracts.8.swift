public import Amazon_Selling_Partner_Feeds_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Feeds.Path {
    public struct Document: Sendable {
        package let contract: AmazonSellingPartnerFeedsContracts.API
        package let feedDocumentId: String
    }
}

extension Amazon.`Selling Partner`.Feeds.Path {
    public func document(_ feedDocumentId: String) -> Amazon.`Selling Partner`.Feeds.Path.Document { .init(contract: contract, feedDocumentId: feedDocumentId) }
}

extension Amazon.`Selling Partner`.Feeds.Path.Document {
    public func get(enableContentEncodingUrlHeader: Bool? = nil) async throws(Amazon.`Selling Partner`.Feeds.Failure) -> Amazon.`Selling Partner`.Feeds.FeedDocument {
        try await self.contract.documents.get(
            feedDocumentId: self.feedDocumentId,
            AmazonSellingPartnerFeedsContracts.API.Documents.Request.GetQuery(enableContentEncodingUrlHeader: enableContentEncodingUrlHeader)
        ).body
    }

    public func getReply(
        enableContentEncodingUrlHeader: Bool? = nil
    ) async throws(Amazon.`Selling Partner`.Feeds.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerFeedsContracts.API.Documents.Reply.GetHeaders, Amazon.`Selling Partner`.Feeds.FeedDocument> {
        try await self.contract.documents.get(
            feedDocumentId: self.feedDocumentId,
            AmazonSellingPartnerFeedsContracts.API.Documents.Request.GetQuery(enableContentEncodingUrlHeader: enableContentEncodingUrlHeader)
        )
    }
}
