#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Vehicles
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles.List.route)
            }
        }
    }
#endif
