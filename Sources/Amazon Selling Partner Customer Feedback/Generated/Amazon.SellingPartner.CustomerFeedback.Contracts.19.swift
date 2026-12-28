public import Amazon_Selling_Partner_Customer_Feedback_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.CustomerFeedback.Path.Item.Reviews {
    public struct Topics: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
        package let asin: String
    }
}

extension Amazon.SellingPartner.CustomerFeedback.Path.Item.Reviews {
    public var topics: Amazon.SellingPartner.CustomerFeedback.Path.Item.Reviews.Topics { .init(contract: contract, asin: asin) }
}

extension Amazon.SellingPartner.CustomerFeedback.Path.Item.Reviews.Topics {
    public func get(
        marketplaceId: String,
        sortBy: String
    ) async throws(Amazon.SellingPartner.CustomerFeedback.Failure) -> AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Topics.Reply.GetReply {
        try await self.contract.items.reviews.topics.get(
            asin: self.asin,
            AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Topics.Request.GetQuery(marketplaceId: marketplaceId, sortBy: sortBy)
        ).body
    }

    public func getReply(
        marketplaceId: String,
        sortBy: String
    ) async throws(Amazon.SellingPartner.CustomerFeedback.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Topics.Reply.GetHeaders,
            AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Topics.Reply.GetReply
        >
    {
        try await self.contract.items.reviews.topics.get(
            asin: self.asin,
            AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Topics.Request.GetQuery(marketplaceId: marketplaceId, sortBy: sortBy)
        )
    }
}
