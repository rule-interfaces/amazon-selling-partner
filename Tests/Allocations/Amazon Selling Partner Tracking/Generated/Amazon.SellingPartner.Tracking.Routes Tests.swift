#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Tracking
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerTrackingContracts.API.Shipments.Track.Get.route) }
        }
    }
#endif
