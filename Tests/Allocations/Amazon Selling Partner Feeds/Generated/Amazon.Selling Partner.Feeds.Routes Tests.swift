#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Feeds
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerFeedsContracts.API.Feeds.List.route", expected: 6) { Benchmark.consume(AmazonSellingPartnerFeedsContracts.API.Feeds.List.route) }
            Self.record("AmazonSellingPartnerFeedsContracts.API.Feeds.Create.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerFeedsContracts.API.Feeds.Create.route) }
            Self.record("AmazonSellingPartnerFeedsContracts.API.Feeds.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerFeedsContracts.API.Feeds.Get.route) }
            Self.record("AmazonSellingPartnerFeedsContracts.API.Feeds.Cancel.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerFeedsContracts.API.Feeds.Cancel.route) }
            Self.record("AmazonSellingPartnerFeedsContracts.API.Documents.Create.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerFeedsContracts.API.Documents.Create.route) }
            Self.record("AmazonSellingPartnerFeedsContracts.API.Documents.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerFeedsContracts.API.Documents.Get.route) }
            Self.record("Amazon.`Selling Partner`.Feeds.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.Feeds.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.Feeds.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.Feeds.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.Feeds.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Feeds.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.Feeds.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.Feeds.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Feeds.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
