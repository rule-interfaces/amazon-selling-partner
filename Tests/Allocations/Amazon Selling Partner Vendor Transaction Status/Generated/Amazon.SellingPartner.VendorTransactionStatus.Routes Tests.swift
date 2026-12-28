#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Vendor_Transaction_Status
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerVendorTransactionStatusContracts.API.Transactions.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerVendorTransactionStatusContracts.API.Transactions.Get.route)
            }
        }
    }
#endif
