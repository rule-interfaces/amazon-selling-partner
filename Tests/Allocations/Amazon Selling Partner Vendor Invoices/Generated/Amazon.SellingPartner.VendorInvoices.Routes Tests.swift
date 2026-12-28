#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Vendor_Invoices
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerVendorInvoicesContracts.API.Invoices.Submit.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerVendorInvoicesContracts.API.Invoices.Submit.route)
            }
        }
    }
#endif
