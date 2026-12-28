#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Shipping
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerShippingContracts.API.Shipments.Containers.Label.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerShippingContracts.API.Shipments.Containers.Label.route)
            }
            Self.record("AmazonSellingPartnerShippingContracts.API.Shipments.Create.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerShippingContracts.API.Shipments.Create.route) }
            Self.record("AmazonSellingPartnerShippingContracts.API.Shipments.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerShippingContracts.API.Shipments.Get.route) }
            Self.record("AmazonSellingPartnerShippingContracts.API.Shipments.Cancel.route", expected: 3) { Benchmark.consume(AmazonSellingPartnerShippingContracts.API.Shipments.Cancel.route) }
            Self.record("AmazonSellingPartnerShippingContracts.API.Shipments.PurchaseLabels.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerShippingContracts.API.Shipments.PurchaseLabels.route)
            }
            Self.record("AmazonSellingPartnerShippingContracts.API.PurchaseShipment.Run.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerShippingContracts.API.PurchaseShipment.Run.route)
            }
            Self.record("AmazonSellingPartnerShippingContracts.API.Rates.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerShippingContracts.API.Rates.Get.route) }
            Self.record("AmazonSellingPartnerShippingContracts.API.Account.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerShippingContracts.API.Account.Get.route) }
            Self.record("AmazonSellingPartnerShippingContracts.API.Tracking.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerShippingContracts.API.Tracking.Get.route) }
        }
    }
#endif
