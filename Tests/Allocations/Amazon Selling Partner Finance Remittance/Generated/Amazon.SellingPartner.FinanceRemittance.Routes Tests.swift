#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Finance_Remittance
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.List.route)
            }
            Self.record("AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Get.route)
            }
        }
    }
#endif
