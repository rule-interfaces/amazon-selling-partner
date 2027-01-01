public import Amazon_Selling_Partner_Product_Pricing_V0_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ProductPricingV0.Path.Item {
    public struct Offers: Sendable {
        package let contract: AmazonSellingPartnerProductPricingV0Contracts.API
        package let asin: String
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path.Item {
    public var offers: Amazon.`Selling Partner`.ProductPricingV0.Path.Item.Offers { .init(contract: contract, asin: asin) }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path.Item.Offers {
    public func get(
        marketplaceId: String,
        itemCondition: AmazonSellingPartnerProductPricingV0Contracts.API.Items.Offers.Request.GetQuery.ItemCondition,
        customerType: AmazonSellingPartnerProductPricingV0Contracts.API.Items.Offers.Request.GetQuery.CustomerType? = nil
    ) async throws(Amazon.`Selling Partner`.ProductPricingV0.Failure) -> Amazon.`Selling Partner`.ProductPricingV0.GetOffersResponse {
        try await self.contract.items.offers.get(
            asin: self.asin,
            AmazonSellingPartnerProductPricingV0Contracts.API.Items.Offers.Request.GetQuery(marketplaceId: marketplaceId, itemCondition: itemCondition, customerType: customerType)
        ).body
    }

    public func getReply(
        marketplaceId: String,
        itemCondition: AmazonSellingPartnerProductPricingV0Contracts.API.Items.Offers.Request.GetQuery.ItemCondition,
        customerType: AmazonSellingPartnerProductPricingV0Contracts.API.Items.Offers.Request.GetQuery.CustomerType? = nil
    ) async throws(Amazon.`Selling Partner`.ProductPricingV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerProductPricingV0Contracts.API.Items.Offers.Reply.GetHeaders, Amazon.`Selling Partner`.ProductPricingV0.GetOffersResponse>
    {
        try await self.contract.items.offers.get(
            asin: self.asin,
            AmazonSellingPartnerProductPricingV0Contracts.API.Items.Offers.Request.GetQuery(marketplaceId: marketplaceId, itemCondition: itemCondition, customerType: customerType)
        )
    }
}
