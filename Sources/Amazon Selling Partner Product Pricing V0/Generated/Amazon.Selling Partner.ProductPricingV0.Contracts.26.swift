public import Amazon_Selling_Partner_Product_Pricing_V0_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ProductPricingV0.Path.Listing {
    public struct Offers: Sendable {
        package let contract: AmazonSellingPartnerProductPricingV0Contracts.API
        package let sellerSku: String
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path.Listing {
    public var offers: Amazon.`Selling Partner`.ProductPricingV0.Path.Listing.Offers { .init(contract: contract, sellerSku: sellerSku) }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path.Listing.Offers {
    public func get(
        marketplaceId: String,
        itemCondition: AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request.GetQuery.ItemCondition,
        customerType: AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request.GetQuery.CustomerType? = nil
    ) async throws(Amazon.`Selling Partner`.ProductPricingV0.Failure) -> Amazon.`Selling Partner`.ProductPricingV0.GetOffersResponse {
        try await self.contract.listings.offers.get(
            sellerSku: self.sellerSku,
            AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request.GetQuery(marketplaceId: marketplaceId, itemCondition: itemCondition, customerType: customerType)
        ).body
    }

    public func getReply(
        marketplaceId: String,
        itemCondition: AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request.GetQuery.ItemCondition,
        customerType: AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request.GetQuery.CustomerType? = nil
    ) async throws(Amazon.`Selling Partner`.ProductPricingV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Reply.GetHeaders, Amazon.`Selling Partner`.ProductPricingV0.GetOffersResponse>
    {
        try await self.contract.listings.offers.get(
            sellerSku: self.sellerSku,
            AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Request.GetQuery(marketplaceId: marketplaceId, itemCondition: itemCondition, customerType: customerType)
        )
    }
}
