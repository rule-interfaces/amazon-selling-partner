public import Amazon_Selling_Partner_Product_Pricing_V0_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ProductPricingV0.Path.Batches.Products.Pricing.V0 {
    public struct ItemOffers: Sendable {
        package let contract: AmazonSellingPartnerProductPricingV0Contracts.API
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path.Batches.Products.Pricing.V0 {
    public var itemOffers: Amazon.`Selling Partner`.ProductPricingV0.Path.Batches.Products.Pricing.V0.ItemOffers { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.ProductPricingV0.Path.Batches.Products.Pricing.V0.ItemOffers {
    public func get(
        requests: [Amazon.`Selling Partner`.ProductPricingV0.ItemOffersRequest]? = nil
    ) async throws(Amazon.`Selling Partner`.ProductPricingV0.Failure) -> Amazon.`Selling Partner`.ProductPricingV0.GetItemOffersBatchResponse {
        try await self.contract.batches.products.pricing.v0.itemOffers.get(
            AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ItemOffers.Request.Get(requests: requests)
        ).body
    }

    public func getReply(
        requests: [Amazon.`Selling Partner`.ProductPricingV0.ItemOffersRequest]? = nil
    ) async throws(Amazon.`Selling Partner`.ProductPricingV0.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ItemOffers.Reply.GetHeaders,
            Amazon.`Selling Partner`.ProductPricingV0.GetItemOffersBatchResponse
        >
    {
        try await self.contract.batches.products.pricing.v0.itemOffers.get(AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ItemOffers.Request.Get(requests: requests))
    }
}
