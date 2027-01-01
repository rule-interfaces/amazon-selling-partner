public import Amazon_Selling_Partner_Customer_Feedback_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.CustomerFeedback.Path.Item.Reviews {
    public struct Topics: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
        package let asin: String
    }
}

extension Amazon.`Selling Partner`.CustomerFeedback.Path.Item.Reviews {
    public var topics: Amazon.`Selling Partner`.CustomerFeedback.Path.Item.Reviews.Topics { .init(contract: contract, asin: asin) }
}

extension Amazon.`Selling Partner`.CustomerFeedback.Path.Item.Reviews.Topics {
    public func get(marketplaceId: String, sortBy: String) async throws(Amazon.`Selling Partner`.CustomerFeedback.Failure) -> Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTopicsResponse? {
        try await self.contract.items.reviews.topics.get(
            asin: self.asin,
            AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Topics.Request.GetQuery(marketplaceId: marketplaceId, sortBy: sortBy)
        ).body
    }

    public func getReply(
        marketplaceId: String,
        sortBy: String
    ) async throws(Amazon.`Selling Partner`.CustomerFeedback.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Topics.Reply.GetHeaders, Amazon.`Selling Partner`.CustomerFeedback.ItemReviewTopicsResponse?>
    {
        try await self.contract.items.reviews.topics.get(
            asin: self.asin,
            AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Topics.Request.GetQuery(marketplaceId: marketplaceId, sortBy: sortBy)
        )
    }
}
