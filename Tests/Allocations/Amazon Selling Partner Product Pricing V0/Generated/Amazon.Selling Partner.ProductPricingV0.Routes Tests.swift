#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Product_Pricing_V0
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerProductPricingV0Contracts.API.Price.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerProductPricingV0Contracts.API.Price.Get.route) }
            Self.record("AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice.Get.route)
            }
            Self.record("AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers.Get.route)
            }
            Self.record("AmazonSellingPartnerProductPricingV0Contracts.API.Items.Offers.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerProductPricingV0Contracts.API.Items.Offers.Get.route)
            }
            Self.record("AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ItemOffers.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ItemOffers.Get.route)
            }
            Self.record("AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers.Get.route)
            }
            Self.record("Amazon.`Selling Partner`.ProductPricingV0.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.ProductPricingV0.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.ProductPricingV0.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.ProductPricingV0.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.ProductPricingV0.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.ProductPricingV0.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.ProductPricingV0.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.ProductPricingV0.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.ProductPricingV0.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
