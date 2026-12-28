#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Replenishment
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.Run.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerReplenishmentContracts.API.SellingPartners.Metrics.Search.Run.route)
            }
            Self.record("AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.Run.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.Run.route)
            }
            Self.record("AmazonSellingPartnerReplenishmentContracts.API.Offers.Search.Run.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerReplenishmentContracts.API.Offers.Search.Run.route)
            }
        }
    }
#endif
