#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Sellers
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerSellersContracts.API.MarketplaceParticipations.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerSellersContracts.API.MarketplaceParticipations.List.route)
            }
            Self.record("AmazonSellingPartnerSellersContracts.API.Account.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerSellersContracts.API.Account.Get.route) }
        }
    }
#endif
