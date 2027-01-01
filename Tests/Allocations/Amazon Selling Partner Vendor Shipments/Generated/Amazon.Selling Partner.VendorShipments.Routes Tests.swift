#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Vendor_Shipments
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerVendorShipmentsContracts.API.ShipmentConfirmations.Submit.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerVendorShipmentsContracts.API.ShipmentConfirmations.Submit.route)
            }
            Self.record("AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.List.route)
            }
            Self.record("AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Submit.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerVendorShipmentsContracts.API.Shipments.Submit.route)
            }
            Self.record("AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerVendorShipmentsContracts.API.TransportLabels.List.route)
            }
        }
    }
#endif
