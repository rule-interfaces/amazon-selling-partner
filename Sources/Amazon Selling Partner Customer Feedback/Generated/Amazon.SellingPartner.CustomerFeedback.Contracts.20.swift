public import Amazon_Selling_Partner_Customer_Feedback_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.CustomerFeedback.Path.Item.Reviews {
    public struct Trends: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
        package let asin: String
    }
}

extension Amazon.SellingPartner.CustomerFeedback.Path.Item.Reviews {
    public var trends: Amazon.SellingPartner.CustomerFeedback.Path.Item.Reviews.Trends { .init(contract: contract, asin: asin) }
}

extension Amazon.SellingPartner.CustomerFeedback.Path.Item.Reviews.Trends {
    public func get(marketplaceId: String) async throws(Amazon.SellingPartner.CustomerFeedback.Failure) -> AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Trends.Reply.GetReply {
        try await self.contract.items.reviews.trends.get(asin: self.asin, AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Trends.Request.GetQuery(marketplaceId: marketplaceId)).body
    }

    public func getReply(
        marketplaceId: String
    ) async throws(Amazon.SellingPartner.CustomerFeedback.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Trends.Reply.GetHeaders,
            AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Trends.Reply.GetReply
        >
    {
        try await self.contract.items.reviews.trends.get(asin: self.asin, AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Trends.Request.GetQuery(marketplaceId: marketplaceId))
    }
}
