public import Amazon_Selling_Partner_Customer_Feedback_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.CustomerFeedback.Path.BrowseNode.Reviews {
    public struct Topics: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
        package let browseNodeId: String
    }
}

extension Amazon.SellingPartner.CustomerFeedback.Path.BrowseNode.Reviews {
    public var topics: Amazon.SellingPartner.CustomerFeedback.Path.BrowseNode.Reviews.Topics { .init(contract: contract, browseNodeId: browseNodeId) }
}

extension Amazon.SellingPartner.CustomerFeedback.Path.BrowseNode.Reviews.Topics {
    public func get(
        marketplaceId: String,
        sortBy: String
    ) async throws(Amazon.SellingPartner.CustomerFeedback.Failure) -> AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply.GetReply {
        try await self.contract.browseNodes.reviews.topics.get(
            browseNodeId: self.browseNodeId,
            AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Request.GetQuery(marketplaceId: marketplaceId, sortBy: sortBy)
        ).body
    }

    public func getReply(
        marketplaceId: String,
        sortBy: String
    ) async throws(Amazon.SellingPartner.CustomerFeedback.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply.GetHeaders,
            AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply.GetReply
        >
    {
        try await self.contract.browseNodes.reviews.topics.get(
            browseNodeId: self.browseNodeId,
            AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Request.GetQuery(marketplaceId: marketplaceId, sortBy: sortBy)
        )
    }
}
