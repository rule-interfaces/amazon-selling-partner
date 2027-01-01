#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Listings_Items
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerListingsItemsContracts.API.Items.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerListingsItemsContracts.API.Items.Get.route) }
            Self.record("AmazonSellingPartnerListingsItemsContracts.API.Items.Replace.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerListingsItemsContracts.API.Items.Replace.route) }
            Self.record("AmazonSellingPartnerListingsItemsContracts.API.Items.Update.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerListingsItemsContracts.API.Items.Update.route) }
            Self.record("AmazonSellingPartnerListingsItemsContracts.API.Items.Delete.route", expected: 4) { Benchmark.consume(AmazonSellingPartnerListingsItemsContracts.API.Items.Delete.route) }
            Self.record("AmazonSellingPartnerListingsItemsContracts.API.Items.List.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerListingsItemsContracts.API.Items.List.route) }
            Self.record("Amazon.`Selling Partner`.ListingsItems.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.ListingsItems.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.ListingsItems.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.ListingsItems.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.ListingsItems.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.ListingsItems.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.ListingsItems.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.ListingsItems.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.ListingsItems.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
