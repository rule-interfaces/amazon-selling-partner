public import Amazon_Selling_Partner_A_Plus_Content_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.APlusContent.Path {
    public struct ContentPublishRecords: Sendable {
        package let contract: AmazonSellingPartnerAPlusContentContracts.API
    }
}

extension Amazon.`Selling Partner`.APlusContent.Path {
    public var contentPublishRecords: Amazon.`Selling Partner`.APlusContent.Path.ContentPublishRecords { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.APlusContent.Path.ContentPublishRecords {
    public func list(
        marketplaceId: String,
        asin: String,
        pageToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure) -> Amazon.`Selling Partner`.APlusContent.SearchContentPublishRecordsResponse {
        try await self.contract.contentPublishRecords.list(
            AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.Request.ListQuery(marketplaceId: marketplaceId, asin: asin, pageToken: pageToken)
        ).body
    }

    public func listReply(
        marketplaceId: String,
        asin: String,
        pageToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.Reply.ListHeaders, Amazon.`Selling Partner`.APlusContent.SearchContentPublishRecordsResponse>
    {
        try await self.contract.contentPublishRecords.list(
            AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.Request.ListQuery(marketplaceId: marketplaceId, asin: asin, pageToken: pageToken)
        )
    }
}
