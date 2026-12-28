public import Amazon_Selling_Partner_Product_Pricing_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.ProductPricing.Path.Offer {
    public struct FeaturedOfferExpectedPrice: Sendable {
        package let contract: AmazonSellingPartnerProductPricingContracts.API
    }
}

extension Amazon.SellingPartner.ProductPricing.Path.Offer {
    public var featuredOfferExpectedPrice: Amazon.SellingPartner.ProductPricing.Path.Offer.FeaturedOfferExpectedPrice { .init(contract: contract) }
}

extension Amazon.SellingPartner.ProductPricing.Path.Offer.FeaturedOfferExpectedPrice {
    public func get(
        requests: [Amazon.SellingPartner.ProductPricing.FeaturedOfferExpectedPriceRequest]? = nil
    ) async throws(Amazon.SellingPartner.ProductPricing.Failure) -> Amazon.SellingPartner.ProductPricing.GetFeaturedOfferExpectedPriceBatchResponse {
        try await self.contract.offer.featuredOfferExpectedPrice.get(AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Request.Get(requests: requests)).body
    }

    public func getReply(
        requests: [Amazon.SellingPartner.ProductPricing.FeaturedOfferExpectedPriceRequest]? = nil
    ) async throws(Amazon.SellingPartner.ProductPricing.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Reply.GetHeaders,
            Amazon.SellingPartner.ProductPricing.GetFeaturedOfferExpectedPriceBatchResponse
        >
    {
        try await self.contract.offer.featuredOfferExpectedPrice.get(AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Request.Get(requests: requests))
    }
}
