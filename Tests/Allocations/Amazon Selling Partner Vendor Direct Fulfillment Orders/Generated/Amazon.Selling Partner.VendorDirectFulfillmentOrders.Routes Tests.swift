#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.List.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders.Get.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.Acknowledgements.Submit.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.Acknowledgements.Submit.route)
            }
        }
    }
#endif
