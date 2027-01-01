public import Amazon_Selling_Partner_A_Plus_Content_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.APlusContent.Path {
    public struct ContentDocuments: Sendable {
        package let contract: AmazonSellingPartnerAPlusContentContracts.API
    }
}

extension Amazon.SellingPartner.APlusContent.Path {
    public var contentDocuments: Amazon.SellingPartner.APlusContent.Path.ContentDocuments { .init(contract: contract) }
}

extension Amazon.SellingPartner.APlusContent.Path.ContentDocuments {
    public func list(marketplaceId: String, pageToken: String? = nil) async throws(Amazon.SellingPartner.APlusContent.Failure) -> Amazon.SellingPartner.APlusContent.SearchContentDocumentsResponse {
        try await self.contract.contentDocuments.list(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.ListQuery(marketplaceId: marketplaceId, pageToken: pageToken)).body
    }

    public func create(
        marketplaceId: String,
        contentDocument: Amazon.SellingPartner.APlusContent.ContentDocument
    ) async throws(Amazon.SellingPartner.APlusContent.Failure) -> Amazon.SellingPartner.APlusContent.PostContentDocumentResponse {
        try await self.contract.contentDocuments.create(
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.CreateQuery(marketplaceId: marketplaceId),
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.Create(contentDocument: contentDocument)
        ).body
    }

    public func listReply(
        marketplaceId: String,
        pageToken: String? = nil
    ) async throws(Amazon.SellingPartner.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.ListHeaders, Amazon.SellingPartner.APlusContent.SearchContentDocumentsResponse>
    {
        try await self.contract.contentDocuments.list(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.ListQuery(marketplaceId: marketplaceId, pageToken: pageToken))
    }

    public func createReply(
        marketplaceId: String,
        contentDocument: Amazon.SellingPartner.APlusContent.ContentDocument
    ) async throws(Amazon.SellingPartner.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.CreateHeaders, Amazon.SellingPartner.APlusContent.PostContentDocumentResponse>
    {
        try await self.contract.contentDocuments.create(
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.CreateQuery(marketplaceId: marketplaceId),
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.Create(contentDocument: contentDocument)
        )
    }
}
