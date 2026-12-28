#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Finances_V0
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.FinancialEvents.List.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.FinancialEvents.List.route)
            }
            Self.record("AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.List.route)
            }
            Self.record("AmazonSellingPartnerFinancesV0Contracts.API.Orders.FinancialEvents.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFinancesV0Contracts.API.Orders.FinancialEvents.List.route)
            }
            Self.record("AmazonSellingPartnerFinancesV0Contracts.API.FinancialEvents.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFinancesV0Contracts.API.FinancialEvents.List.route)
            }
        }
    }
#endif
