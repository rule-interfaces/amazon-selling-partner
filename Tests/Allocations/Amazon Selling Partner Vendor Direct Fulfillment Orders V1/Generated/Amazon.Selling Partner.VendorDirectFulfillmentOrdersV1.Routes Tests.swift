#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders_V1
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.PurchaseOrders.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.PurchaseOrders.List.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.PurchaseOrders.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.PurchaseOrders.Get.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.Acknowledgements.Submit.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.Acknowledgements.Submit.route)
            }
        }
    }
#endif
