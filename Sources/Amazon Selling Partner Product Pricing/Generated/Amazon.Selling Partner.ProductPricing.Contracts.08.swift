public import Amazon_Selling_Partner_Product_Pricing_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ProductPricing.Path.Offer {
    public struct FeaturedOfferExpectedPrice: Sendable {
        package let contract: AmazonSellingPartnerProductPricingContracts.API
    }
}

extension Amazon.`Selling Partner`.ProductPricing.Path.Offer {
    public var featuredOfferExpectedPrice: Amazon.`Selling Partner`.ProductPricing.Path.Offer.FeaturedOfferExpectedPrice { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.ProductPricing.Path.Offer.FeaturedOfferExpectedPrice {
    public func get(
        requests: [Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPriceRequest]? = nil
    ) async throws(Amazon.`Selling Partner`.ProductPricing.Failure) -> Amazon.`Selling Partner`.ProductPricing.GetFeaturedOfferExpectedPriceBatchResponse {
        try await self.contract.offer.featuredOfferExpectedPrice.get(AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Request.Get(requests: requests)).body
    }

    public func getReply(
        requests: [Amazon.`Selling Partner`.ProductPricing.FeaturedOfferExpectedPriceRequest]? = nil
    ) async throws(Amazon.`Selling Partner`.ProductPricing.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Reply.GetHeaders,
            Amazon.`Selling Partner`.ProductPricing.GetFeaturedOfferExpectedPriceBatchResponse
        >
    {
        try await self.contract.offer.featuredOfferExpectedPrice.get(AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Request.Get(requests: requests))
    }
}
