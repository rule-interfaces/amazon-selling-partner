public import Amazon_Selling_Partner_Customer_Feedback_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.CustomerFeedback.Path.BrowseNode.Reviews {
    public struct Topics: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
        package let browseNodeId: String
    }
}

extension Amazon.`Selling Partner`.CustomerFeedback.Path.BrowseNode.Reviews {
    public var topics: Amazon.`Selling Partner`.CustomerFeedback.Path.BrowseNode.Reviews.Topics { .init(contract: contract, browseNodeId: browseNodeId) }
}

extension Amazon.`Selling Partner`.CustomerFeedback.Path.BrowseNode.Reviews.Topics {
    public func get(
        marketplaceId: String,
        sortBy: String
    ) async throws(Amazon.`Selling Partner`.CustomerFeedback.Failure) -> Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTopicsResponse? {
        try await self.contract.browseNodes.reviews.topics.get(
            browseNodeId: self.browseNodeId,
            AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Request.GetQuery(marketplaceId: marketplaceId, sortBy: sortBy)
        ).body
    }

    public func getReply(
        marketplaceId: String,
        sortBy: String
    ) async throws(Amazon.`Selling Partner`.CustomerFeedback.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply.GetHeaders, Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTopicsResponse?>
    {
        try await self.contract.browseNodes.reviews.topics.get(
            browseNodeId: self.browseNodeId,
            AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Request.GetQuery(marketplaceId: marketplaceId, sortBy: sortBy)
        )
    }
}
