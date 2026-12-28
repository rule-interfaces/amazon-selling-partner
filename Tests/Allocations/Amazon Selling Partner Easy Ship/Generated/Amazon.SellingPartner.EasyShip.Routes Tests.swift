#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Easy_Ship
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerEasyShipContracts.API.TimeSlot.List.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerEasyShipContracts.API.TimeSlot.List.route) }
            Self.record("AmazonSellingPartnerEasyShipContracts.API.Package.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerEasyShipContracts.API.Package.Get.route) }
            Self.record("AmazonSellingPartnerEasyShipContracts.API.Package.Create.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerEasyShipContracts.API.Package.Create.route) }
            Self.record("AmazonSellingPartnerEasyShipContracts.API.Package.Update.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerEasyShipContracts.API.Package.Update.route) }
            Self.record("AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Create.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk.Create.route)
            }
        }
    }
#endif
