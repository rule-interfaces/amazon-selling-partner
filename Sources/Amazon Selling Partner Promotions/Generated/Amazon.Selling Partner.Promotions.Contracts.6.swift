public import Amazon_Selling_Partner_Promotions_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Promotions.Path {
    public struct Promotion: Sendable {
        package let contract: AmazonSellingPartnerPromotionsContracts.API
        package let promotionId: String
    }
}

extension Amazon.`Selling Partner`.Promotions.Path {
    public func promotion(_ promotionId: String) -> Amazon.`Selling Partner`.Promotions.Path.Promotion { .init(contract: contract, promotionId: promotionId) }
}

extension Amazon.`Selling Partner`.Promotions.Path.Promotion {
    public func get(
        includedData: Amazon.`Selling Partner`.Promotions.Joined<AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.GetQuery.IncludedData>? = nil,
        locale: String? = nil
    ) async throws(Amazon.`Selling Partner`.Promotions.Failure) -> Amazon.`Selling Partner`.Promotions.GetPromotionResponse {
        try await self.contract.promotions.get(promotionId: self.promotionId, AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.GetQuery(includedData: includedData, locale: locale)).body
    }

    public func getReply(
        includedData: Amazon.`Selling Partner`.Promotions.Joined<AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.GetQuery.IncludedData>? = nil,
        locale: String? = nil
    ) async throws(Amazon.`Selling Partner`.Promotions.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerPromotionsContracts.API.Promotions.Reply.GetHeaders, Amazon.`Selling Partner`.Promotions.GetPromotionResponse>
    {
        try await self.contract.promotions.get(promotionId: self.promotionId, AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.GetQuery(includedData: includedData, locale: locale))
    }
}
