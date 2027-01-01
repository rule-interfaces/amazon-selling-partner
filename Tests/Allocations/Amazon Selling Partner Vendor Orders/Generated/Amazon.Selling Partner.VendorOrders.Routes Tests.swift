#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Vendor_Orders
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.List.route)
            }
            Self.record("AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders.Get.route)
            }
            Self.record("AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Submit.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Submit.route)
            }
            Self.record("AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus.List.route)
            }
        }
    }
#endif
