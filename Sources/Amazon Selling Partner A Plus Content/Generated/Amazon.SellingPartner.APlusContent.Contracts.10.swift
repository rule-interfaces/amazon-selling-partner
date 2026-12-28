public import Amazon_Selling_Partner_A_Plus_Content_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.APlusContent.Path {
    public struct ContentPublishRecords: Sendable {
        package let contract: AmazonSellingPartnerAPlusContentContracts.API
    }
}

extension Amazon.SellingPartner.APlusContent.Path {
    public var contentPublishRecords: Amazon.SellingPartner.APlusContent.Path.ContentPublishRecords { .init(contract: contract) }
}

extension Amazon.SellingPartner.APlusContent.Path.ContentPublishRecords {
    public func list(
        marketplaceId: String,
        asin: String,
        pageToken: String? = nil
    ) async throws(Amazon.SellingPartner.APlusContent.Failure) -> Amazon.SellingPartner.APlusContent.SearchContentPublishRecordsResponse {
        try await self.contract.contentPublishRecords.list(
            AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.Request.ListQuery(marketplaceId: marketplaceId, asin: asin, pageToken: pageToken)
        ).body
    }

    public func listReply(
        marketplaceId: String,
        asin: String,
        pageToken: String? = nil
    ) async throws(Amazon.SellingPartner.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.Reply.ListHeaders, Amazon.SellingPartner.APlusContent.SearchContentPublishRecordsResponse>
    {
        try await self.contract.contentPublishRecords.list(
            AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.Request.ListQuery(marketplaceId: marketplaceId, asin: asin, pageToken: pageToken)
        )
    }
}
