import Amazon_Selling_Partner_Product_Pricing
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.ProductPricing Tests` {}

extension `Amazon.Selling Partner.ProductPricing Tests` {
    @Test
    func `the examples of the description are read and written`() throws {
        let paths = try Example.description("product-pricing-api-model/productPricing_2022-05-01")["paths"]
        var count = 0
        count += Example.holds(
            Example.replies(
                paths["/batches/products/pricing/2022-05-01/offer/featuredOfferExpectedPrice"]["post"]["responses"]["200"],
                at: "POST /batches/products/pricing/2022-05-01/offer/featuredOfferExpectedPrice 200"
            ),
            as: Amazon.`Selling Partner`.ProductPricing.GetFeaturedOfferExpectedPriceBatchResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/batches/products/pricing/2022-05-01/offer/featuredOfferExpectedPrice"]["post"]["responses"]["200"],
                at: "POST /batches/products/pricing/2022-05-01/offer/featuredOfferExpectedPrice 200"
            ),
            as: AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Request.Get.self
        )
        count += Example.holds(
            Example.replies(
                paths["/batches/products/pricing/2022-05-01/items/competitiveSummary"]["post"]["responses"]["200"],
                at: "POST /batches/products/pricing/2022-05-01/items/competitiveSummary 200"
            ),
            as: Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryBatchResponse.self
        )
        count += Example.holds(
            Example.requests(
                paths["/batches/products/pricing/2022-05-01/items/competitiveSummary"]["post"]["responses"]["200"],
                at: "POST /batches/products/pricing/2022-05-01/items/competitiveSummary 200"
            ),
            as: AmazonSellingPartnerProductPricingContracts.API.Items.CompetitiveSummary.Request.Get.self
        )
        #expect(count == 6)
    }
}
