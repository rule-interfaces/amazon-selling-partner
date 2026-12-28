#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Transactions
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API.Transactions.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentTransactionsContracts.API.Transactions.Get.route)
            }
        }
    }
#endif
