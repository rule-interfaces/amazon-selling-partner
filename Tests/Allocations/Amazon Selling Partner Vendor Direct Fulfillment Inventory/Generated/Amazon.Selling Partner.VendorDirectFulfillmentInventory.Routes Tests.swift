#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Inventory
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API.Warehouses.SubmitItems.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API.Warehouses.SubmitItems.route)
            }
        }
    }
#endif
