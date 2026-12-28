#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Finances_Invoices
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.List.route)
            }
            Self.record("AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFinancesInvoicesContracts.API.Invoices.Get.route)
            }
        }
    }
#endif
