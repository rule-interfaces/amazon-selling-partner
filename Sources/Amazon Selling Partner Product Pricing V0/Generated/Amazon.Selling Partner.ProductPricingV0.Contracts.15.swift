public import Amazon_Selling_Partner_Product_Pricing_V0_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ProductPricingV0.Path {
    public struct Price: Sendable {
        package let contract: AmazonSellingPartnerProductPricingV0Contracts.API
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path {
    public var price: Amazon.`Selling Partner`.ProductPricingV0.Path.Price { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path.Price {
    public func get(
        marketplaceId: String,
        itemType: AmazonSellingPartnerProductPricingV0Contracts.API.Price.Request.GetQuery.ItemType,
        asins: Amazon.`Selling Partner`.ProductPricingV0.Joined<String>? = nil,
        skus: Amazon.`Selling Partner`.ProductPricingV0.Joined<String>? = nil,
        itemCondition: AmazonSellingPartnerProductPricingV0Contracts.API.Price.Request.GetQuery.ItemCondition? = nil,
        offerType: AmazonSellingPartnerProductPricingV0Contracts.API.Price.Request.GetQuery.OfferType? = nil
    ) async throws(Amazon.`Selling Partner`.ProductPricingV0.Failure) -> Amazon.`Selling Partner`.ProductPricingV0.GetPricingResponse {
        try await self.contract.price.get(
            AmazonSellingPartnerProductPricingV0Contracts.API.Price.Request.GetQuery(
                marketplaceId: marketplaceId,
                itemType: itemType,
                asins: asins,
                skus: skus,
                itemCondition: itemCondition,
                offerType: offerType
            )
        ).body
    }

    public func getReply(
        marketplaceId: String,
        itemType: AmazonSellingPartnerProductPricingV0Contracts.API.Price.Request.GetQuery.ItemType,
        asins: Amazon.`Selling Partner`.ProductPricingV0.Joined<String>? = nil,
        skus: Amazon.`Selling Partner`.ProductPricingV0.Joined<String>? = nil,
        itemCondition: AmazonSellingPartnerProductPricingV0Contracts.API.Price.Request.GetQuery.ItemCondition? = nil,
        offerType: AmazonSellingPartnerProductPricingV0Contracts.API.Price.Request.GetQuery.OfferType? = nil
    ) async throws(Amazon.`Selling Partner`.ProductPricingV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerProductPricingV0Contracts.API.Price.Reply.GetHeaders, Amazon.`Selling Partner`.ProductPricingV0.GetPricingResponse>
    {
        try await self.contract.price.get(
            AmazonSellingPartnerProductPricingV0Contracts.API.Price.Request.GetQuery(
                marketplaceId: marketplaceId,
                itemType: itemType,
                asins: asins,
                skus: skus,
                itemCondition: itemCondition,
                offerType: offerType
            )
        )
    }
}
