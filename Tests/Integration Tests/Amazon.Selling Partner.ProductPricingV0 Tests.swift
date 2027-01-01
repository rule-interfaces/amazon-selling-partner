import Amazon_Selling_Partner_Product_Pricing_V0
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.ProductPricingV0 Tests` {}

extension `Amazon.Selling Partner.ProductPricingV0 Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("product-pricing-api-model/productPricingV0")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/products/pricing/v0/price"]["get"]["responses"]["200"],
                at: "GET /products/pricing/v0/price 200"
            ),
            as: Amazon.`Selling Partner`.ProductPricingV0.GetPricingResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/products/pricing/v0/competitivePrice"]["get"]["responses"]["200"],
                at: "GET /products/pricing/v0/competitivePrice 200"
            ),
            as: Amazon.`Selling Partner`.ProductPricingV0.GetPricingResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/products/pricing/v0/listings/{SellerSKU}/offers"]["get"]["responses"]["200"],
                at: "GET /products/pricing/v0/listings/{SellerSKU}/offers 200"
            ),
            as: Amazon.`Selling Partner`.ProductPricingV0.GetOffersResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/products/pricing/v0/items/{Asin}/offers"]["get"]["responses"]["200"],
                at: "GET /products/pricing/v0/items/{Asin}/offers 200"
            ),
            as: Amazon.`Selling Partner`.ProductPricingV0.GetOffersResponse.self
        )
        count += Example.holds(
            Example.replies(
                paths["/batches/products/pricing/v0/itemOffers"]["post"]["responses"]["200"],
                at: "POST /batches/products/pricing/v0/itemOffers 200"
            ),
            as: Amazon.`Selling Partner`.ProductPricingV0.GetItemOffersBatchResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/batches/products/pricing/v0/itemOffers"]["post"]["responses"]["200"],
                at: "POST /batches/products/pricing/v0/itemOffers 200"
            ),
            as: AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ItemOffers.Request.Get.self
        )
        count += Example.holds(
            Example.replies(
                paths["/batches/products/pricing/v0/listingOffers"]["post"]["responses"]["200"],
                at: "POST /batches/products/pricing/v0/listingOffers 200"
            ),
            as: Amazon.`Selling Partner`.ProductPricingV0.GetListingOffersBatchResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/batches/products/pricing/v0/listingOffers"]["post"]["responses"]["200"],
                at: "POST /batches/products/pricing/v0/listingOffers 200"
            ),
            as: AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers.Request.Get.self
        )
        #expect(count == 14)
    }
}
