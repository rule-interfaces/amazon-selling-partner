#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Shipment_Invoicing
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Status.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Status.Get.route)
            }
            Self.record("AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Submit.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Invoice.Submit.route)
            }
            Self.record("AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerShipmentInvoicingContracts.API.Shipments.Get.route)
            }
        }
    }
#endif
