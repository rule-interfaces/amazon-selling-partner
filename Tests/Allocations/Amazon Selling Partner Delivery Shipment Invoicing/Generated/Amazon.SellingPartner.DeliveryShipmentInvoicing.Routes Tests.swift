#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Delivery_Shipment_Invoicing
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Status.Get.route)
            }
            Self.record("AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Submit.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerDeliveryShipmentInvoicingContracts.API.Invoice.Submit.route)
            }
        }
    }
#endif
