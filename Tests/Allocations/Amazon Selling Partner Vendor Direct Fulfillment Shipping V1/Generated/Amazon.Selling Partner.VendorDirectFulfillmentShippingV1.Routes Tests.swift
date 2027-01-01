#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_V1
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.List.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Submit.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Submit.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShippingLabels.Get.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations.Submit.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentConfirmations.Submit.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentStatusUpdates.Submit.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.ShipmentStatusUpdates.Submit.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.List.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.List.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Get.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.CustomerInvoices.Get.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.PackingSlips.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.PackingSlips.List.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.PackingSlips.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingV1Contracts.API.PackingSlips.Get.route)
            }
        }
    }
#endif
