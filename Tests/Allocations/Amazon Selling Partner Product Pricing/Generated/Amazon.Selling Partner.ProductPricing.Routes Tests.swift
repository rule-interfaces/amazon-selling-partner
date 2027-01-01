#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Product_Pricing
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice.Get.route)
            }
            Self.record("AmazonSellingPartnerProductPricingContracts.API.Items.CompetitiveSummary.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerProductPricingContracts.API.Items.CompetitiveSummary.Get.route)
            }
        }
    }
#endif
