public import Amazon_Selling_Partner_A_Plus_Content_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.APlusContent.Path.ContentDocument {
    public struct Asins: Sendable {
        package let contract: AmazonSellingPartnerAPlusContentContracts.API
        package let contentReferenceKey: String
    }
}

extension Amazon.`Selling Partner`.APlusContent.Path.ContentDocument {
    public var asins: Amazon.`Selling Partner`.APlusContent.Path.ContentDocument.Asins { .init(contract: contract, contentReferenceKey: contentReferenceKey) }
}

extension Amazon.`Selling Partner`.APlusContent.Path.ContentDocument.Asins {
    public func list(
        marketplaceId: String,
        includedDataSet: Amazon.`Selling Partner`.APlusContent.Joined<String>? = nil,
        asinSet: Amazon.`Selling Partner`.APlusContent.Joined<String>? = nil,
        pageToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure) -> Amazon.`Selling Partner`.APlusContent.ListContentDocumentAsinRelationsResponse {
        try await self.contract.contentDocuments.asins.list(
            contentReferenceKey: self.contentReferenceKey,
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Request.ListQuery(
                marketplaceId: marketplaceId,
                includedDataSet: includedDataSet,
                asinSet: asinSet,
                pageToken: pageToken
            )
        ).body
    }

    public func replace(
        marketplaceId: String,
        asinSet: [String]
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure) -> Amazon.`Selling Partner`.APlusContent.PostContentDocumentAsinRelationsResponse {
        try await self.contract.contentDocuments.asins.replace(
            contentReferenceKey: self.contentReferenceKey,
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Request.ReplaceQuery(marketplaceId: marketplaceId),
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Request.Replace(asinSet: asinSet)
        ).body
    }

    public func listReply(
        marketplaceId: String,
        includedDataSet: Amazon.`Selling Partner`.APlusContent.Joined<String>? = nil,
        asinSet: Amazon.`Selling Partner`.APlusContent.Joined<String>? = nil,
        pageToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Reply.ListHeaders, Amazon.`Selling Partner`.APlusContent.ListContentDocumentAsinRelationsResponse>
    {
        try await self.contract.contentDocuments.asins.list(
            contentReferenceKey: self.contentReferenceKey,
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Request.ListQuery(
                marketplaceId: marketplaceId,
                includedDataSet: includedDataSet,
                asinSet: asinSet,
                pageToken: pageToken
            )
        )
    }

    public func replaceReply(
        marketplaceId: String,
        asinSet: [String]
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Reply.ReplaceHeaders, Amazon.`Selling Partner`.APlusContent.PostContentDocumentAsinRelationsResponse>
    {
        try await self.contract.contentDocuments.asins.replace(
            contentReferenceKey: self.contentReferenceKey,
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Request.ReplaceQuery(marketplaceId: marketplaceId),
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Request.Replace(asinSet: asinSet)
        )
    }
}
