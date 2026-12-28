#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.List.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Submit.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Submit.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Get.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Create.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShippingLabels.Create.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentConfirmations.Submit.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentConfirmations.Submit.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentStatusUpdates.Submit.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ShipmentStatusUpdates.Submit.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.CustomerInvoices.List.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.CustomerInvoices.List.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.CustomerInvoices.Get.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.CustomerInvoices.Get.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.PackingSlips.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.PackingSlips.List.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.PackingSlips.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.PackingSlips.Get.route)
            }
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Create.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentShippingContracts.API.ContainerLabel.Create.route)
            }
        }
    }
#endif
