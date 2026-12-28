public import Amazon_Selling_Partner_Customer_Feedback_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.CustomerFeedback.Path.BrowseNode.Reviews {
    public struct Trends: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
        package let browseNodeId: String
    }
}

extension Amazon.SellingPartner.CustomerFeedback.Path.BrowseNode.Reviews {
    public var trends: Amazon.SellingPartner.CustomerFeedback.Path.BrowseNode.Reviews.Trends { .init(contract: contract, browseNodeId: browseNodeId) }
}

extension Amazon.SellingPartner.CustomerFeedback.Path.BrowseNode.Reviews.Trends {
    public func get(marketplaceId: String) async throws(Amazon.SellingPartner.CustomerFeedback.Failure) -> AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Reply.GetReply {
        try await self.contract.browseNodes.reviews.trends.get(
            browseNodeId: self.browseNodeId,
            AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Request.GetQuery(marketplaceId: marketplaceId)
        ).body
    }

    public func getReply(
        marketplaceId: String
    ) async throws(Amazon.SellingPartner.CustomerFeedback.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Reply.GetHeaders,
            AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Reply.GetReply
        >
    {
        try await self.contract.browseNodes.reviews.trends.get(
            browseNodeId: self.browseNodeId,
            AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Request.GetQuery(marketplaceId: marketplaceId)
        )
    }
}
