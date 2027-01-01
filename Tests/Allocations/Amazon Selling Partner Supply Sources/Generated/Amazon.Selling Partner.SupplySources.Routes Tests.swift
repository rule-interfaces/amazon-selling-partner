#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Supply_Sources
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Update.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Update.route)
            }
            Self.record("AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.List.route)
            }
            Self.record("AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Create.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Create.route)
            }
            Self.record("AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Get.route)
            }
            Self.record("AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Update.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Update.route)
            }
            Self.record("AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Archive.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Archive.route)
            }
        }
    }
#endif
