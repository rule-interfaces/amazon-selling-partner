public import Amazon_Selling_Partner_A_Plus_Content_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.APlusContent.Path {
    public struct ContentDocuments: Sendable {
        package let contract: AmazonSellingPartnerAPlusContentContracts.API
    }
}

extension Amazon.`Selling Partner`.APlusContent.Path {
    public var contentDocuments: Amazon.`Selling Partner`.APlusContent.Path.ContentDocuments { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.APlusContent.Path.ContentDocuments {
    public func list(
        marketplaceId: String,
        pageToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure) -> Amazon.`Selling Partner`.APlusContent.SearchContentDocumentsResponse {
        try await self.contract.contentDocuments.list(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.ListQuery(marketplaceId: marketplaceId, pageToken: pageToken)).body
    }

    public func create(
        marketplaceId: String,
        contentDocument: Amazon.`Selling Partner`.APlusContent.ContentDocument
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure) -> Amazon.`Selling Partner`.APlusContent.PostContentDocumentResponse {
        try await self.contract.contentDocuments.create(
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.CreateQuery(marketplaceId: marketplaceId),
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.Create(contentDocument: contentDocument)
        ).body
    }

    public func listReply(
        marketplaceId: String,
        pageToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.ListHeaders, Amazon.`Selling Partner`.APlusContent.SearchContentDocumentsResponse>
    {
        try await self.contract.contentDocuments.list(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.ListQuery(marketplaceId: marketplaceId, pageToken: pageToken))
    }

    public func createReply(
        marketplaceId: String,
        contentDocument: Amazon.`Selling Partner`.APlusContent.ContentDocument
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.CreateHeaders, Amazon.`Selling Partner`.APlusContent.PostContentDocumentResponse>
    {
        try await self.contract.contentDocuments.create(
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.CreateQuery(marketplaceId: marketplaceId),
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.Create(contentDocument: contentDocument)
        )
    }
}
