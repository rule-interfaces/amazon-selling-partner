public import Amazon_Selling_Partner_Product_Pricing_V0_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.ProductPricingV0.Path {
    public struct CompetitivePrice: Sendable {
        package let contract: AmazonSellingPartnerProductPricingV0Contracts.API
    }
}

extension Amazon.SellingPartner.ProductPricingV0.Path {
    public var competitivePrice: Amazon.SellingPartner.ProductPricingV0.Path.CompetitivePrice { .init(contract: contract) }
}

extension Amazon.SellingPartner.ProductPricingV0.Path.CompetitivePrice {
    public func get(
        marketplaceId: String,
        itemType: AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice.Request.GetQuery.ItemType,
        asins: Amazon.SellingPartner.ProductPricingV0.Joined<String>? = nil,
        skus: Amazon.SellingPartner.ProductPricingV0.Joined<String>? = nil,
        customerType: AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice.Request.GetQuery.CustomerType? = nil
    ) async throws(Amazon.SellingPartner.ProductPricingV0.Failure) -> Amazon.SellingPartner.ProductPricingV0.GetPricingResponse {
        try await self.contract.competitivePrice.get(
            AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice.Request.GetQuery(marketplaceId: marketplaceId, itemType: itemType, asins: asins, skus: skus, customerType: customerType)
        ).body
    }

    public func getReply(
        marketplaceId: String,
        itemType: AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice.Request.GetQuery.ItemType,
        asins: Amazon.SellingPartner.ProductPricingV0.Joined<String>? = nil,
        skus: Amazon.SellingPartner.ProductPricingV0.Joined<String>? = nil,
        customerType: AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice.Request.GetQuery.CustomerType? = nil
    ) async throws(Amazon.SellingPartner.ProductPricingV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice.Reply.GetHeaders, Amazon.SellingPartner.ProductPricingV0.GetPricingResponse>
    {
        try await self.contract.competitivePrice.get(
            AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice.Request.GetQuery(marketplaceId: marketplaceId, itemType: itemType, asins: asins, skus: skus, customerType: customerType)
        )
    }
}
