#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Application_Management
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerApplicationManagementContracts.API.ClientSecret.Rotate.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerApplicationManagementContracts.API.ClientSecret.Rotate.route)
            }
        }
    }
#endif
