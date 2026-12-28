#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Sandbox_Data
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Generate.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Generate.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Transactions.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Transactions.Get.route)
            }
        }
    }
#endif
