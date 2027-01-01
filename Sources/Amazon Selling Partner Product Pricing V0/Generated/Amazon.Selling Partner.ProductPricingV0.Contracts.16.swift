public import Amazon_Selling_Partner_Product_Pricing_V0_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ProductPricingV0.Path {
    public struct CompetitivePrice: Sendable {
        package let contract: AmazonSellingPartnerProductPricingV0Contracts.API
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path {
    public var competitivePrice: Amazon.`Selling Partner`.ProductPricingV0.Path.CompetitivePrice { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path.CompetitivePrice {
    public func get(
        marketplaceId: String,
        itemType: AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice.Request.GetQuery.ItemType,
        asins: Amazon.`Selling Partner`.ProductPricingV0.Joined<String>? = nil,
        skus: Amazon.`Selling Partner`.ProductPricingV0.Joined<String>? = nil,
        customerType: AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice.Request.GetQuery.CustomerType? = nil
    ) async throws(Amazon.`Selling Partner`.ProductPricingV0.Failure) -> Amazon.`Selling Partner`.ProductPricingV0.GetPricingResponse {
        try await self.contract.competitivePrice.get(
            AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice.Request.GetQuery(marketplaceId: marketplaceId, itemType: itemType, asins: asins, skus: skus, customerType: customerType)
        ).body
    }

    public func getReply(
        marketplaceId: String,
        itemType: AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice.Request.GetQuery.ItemType,
        asins: Amazon.`Selling Partner`.ProductPricingV0.Joined<String>? = nil,
        skus: Amazon.`Selling Partner`.ProductPricingV0.Joined<String>? = nil,
        customerType: AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice.Request.GetQuery.CustomerType? = nil
    ) async throws(Amazon.`Selling Partner`.ProductPricingV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice.Reply.GetHeaders, Amazon.`Selling Partner`.ProductPricingV0.GetPricingResponse>
    {
        try await self.contract.competitivePrice.get(
            AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice.Request.GetQuery(marketplaceId: marketplaceId, itemType: itemType, asins: asins, skus: skus, customerType: customerType)
        )
    }
}
