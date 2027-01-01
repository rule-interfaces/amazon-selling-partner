public import Amazon_Selling_Partner_Customer_Feedback_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.CustomerFeedback.Path.BrowseNode.Returns {
    public struct Trends: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
        package let browseNodeId: String
    }
}

extension Amazon.`Selling Partner`.CustomerFeedback.Path.BrowseNode.Returns {
    public var trends: Amazon.`Selling Partner`.CustomerFeedback.Path.BrowseNode.Returns.Trends { .init(contract: contract, browseNodeId: browseNodeId) }
}

extension Amazon.`Selling Partner`.CustomerFeedback.Path.BrowseNode.Returns.Trends {
    public func get(marketplaceId: String) async throws(Amazon.`Selling Partner`.CustomerFeedback.Failure) -> Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReturnTrendsResponse? {
        try await self.contract.browseNodes.returns.trends.get(
            browseNodeId: self.browseNodeId,
            AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Returns.Trends.Request.GetQuery(marketplaceId: marketplaceId)
        ).body
    }

    public func getReply(
        marketplaceId: String
    ) async throws(Amazon.`Selling Partner`.CustomerFeedback.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Returns.Trends.Reply.GetHeaders, Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReturnTrendsResponse?>
    {
        try await self.contract.browseNodes.returns.trends.get(
            browseNodeId: self.browseNodeId,
            AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Returns.Trends.Request.GetQuery(marketplaceId: marketplaceId)
        )
    }
}
