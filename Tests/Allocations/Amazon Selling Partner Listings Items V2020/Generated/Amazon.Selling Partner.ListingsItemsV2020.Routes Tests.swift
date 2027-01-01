#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Listings_Items_V2020
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Replace.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Replace.route)
            }
            Self.record("AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Update.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Update.route)
            }
            Self.record("AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Delete.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Delete.route)
            }
            Self.record("Amazon.`Selling Partner`.ListingsItemsV2020.Joined.Fields.shape", expected: 2) {
                Benchmark.consume(Amazon.`Selling Partner`.ListingsItemsV2020.Joined<Swift.Int64>.fields.shape)
            }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.ListingsItemsV2020.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.ListingsItemsV2020.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.ListingsItemsV2020.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.ListingsItemsV2020.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.ListingsItemsV2020.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.ListingsItemsV2020.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.ListingsItemsV2020.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
