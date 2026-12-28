#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Payments
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Submit.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentPaymentsContracts.API.Invoices.Submit.route)
            }
        }
    }
#endif
