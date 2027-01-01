#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Product_Fees
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerProductFeesContracts.API.Listings.FeesEstimate.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerProductFeesContracts.API.Listings.FeesEstimate.route)
            }
            Self.record("AmazonSellingPartnerProductFeesContracts.API.Items.FeesEstimate.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerProductFeesContracts.API.Items.FeesEstimate.route)
            }
            Self.record("AmazonSellingPartnerProductFeesContracts.API.FeesEstimate.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerProductFeesContracts.API.FeesEstimate.Get.route) }
        }
    }
#endif
