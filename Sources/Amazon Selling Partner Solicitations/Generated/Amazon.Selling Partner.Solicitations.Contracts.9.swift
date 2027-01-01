public import Amazon_Selling_Partner_Solicitations_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Solicitations.Path.Order.Solicitations {
    public struct ProductReviewAndSellerFeedback: Sendable {
        package let contract: AmazonSellingPartnerSolicitationsContracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.`Selling Partner`.Solicitations.Path.Order.Solicitations {
    public var productReviewAndSellerFeedback: Amazon.`Selling Partner`.Solicitations.Path.Order.Solicitations.ProductReviewAndSellerFeedback {
        .init(contract: contract, amazonOrderId: amazonOrderId)
    }
}

extension Amazon.`Selling Partner`.Solicitations.Path.Order.Solicitations.ProductReviewAndSellerFeedback {
    public func callAsFunction(
        marketplaceIds: Amazon.`Selling Partner`.Solicitations.Joined<String>
    ) async throws(Amazon.`Selling Partner`.Solicitations.Failure) -> Amazon.`Selling Partner`.Solicitations.CreateProductReviewAndSellerFeedbackSolicitationResponse {
        try await self.contract.orders.solicitations.productReviewAndSellerFeedback(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds)
        ).body
    }

    public func reply(
        marketplaceIds: Amazon.`Selling Partner`.Solicitations.Joined<String>
    ) async throws(Amazon.`Selling Partner`.Solicitations.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback.Reply.CallAsFunctionHeaders,
            Amazon.`Selling Partner`.Solicitations.CreateProductReviewAndSellerFeedbackSolicitationResponse
        >
    {
        try await self.contract.orders.solicitations.productReviewAndSellerFeedback(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds)
        )
    }
}
