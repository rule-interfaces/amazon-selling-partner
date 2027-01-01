#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Promotions
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections.Get.route)
            }
            Self.record("AmazonSellingPartnerPromotionsContracts.API.Promotions.List.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerPromotionsContracts.API.Promotions.List.route) }
            Self.record("AmazonSellingPartnerPromotionsContracts.API.Promotions.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerPromotionsContracts.API.Promotions.Get.route) }
            Self.record("Amazon.`Selling Partner`.Promotions.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.Promotions.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.Promotions.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.Promotions.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.Promotions.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Promotions.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.Promotions.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.Promotions.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Promotions.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
