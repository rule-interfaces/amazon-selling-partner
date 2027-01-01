#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Support
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerSupportContracts.API.CasesValue.Contacts.List.route)
            }
            Self.record("AmazonSellingPartnerSupportContracts.API.CasesValue.List.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerSupportContracts.API.CasesValue.List.route) }
            Self.record("AmazonSellingPartnerSupportContracts.API.CasesValue.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerSupportContracts.API.CasesValue.Get.route) }
        }
    }
#endif
