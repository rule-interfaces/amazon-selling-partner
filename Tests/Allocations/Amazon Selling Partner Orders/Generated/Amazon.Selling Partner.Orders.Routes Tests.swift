#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Orders
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.Run.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.Run.route)
            }
            Self.record("AmazonSellingPartnerOrdersContracts.API.Orders.List.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerOrdersContracts.API.Orders.List.route) }
            Self.record("AmazonSellingPartnerOrdersContracts.API.Orders.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerOrdersContracts.API.Orders.Get.route) }
            Self.record("Amazon.`Selling Partner`.Orders.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.Orders.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.Orders.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.Orders.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.Orders.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Orders.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.Orders.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.Orders.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Orders.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
