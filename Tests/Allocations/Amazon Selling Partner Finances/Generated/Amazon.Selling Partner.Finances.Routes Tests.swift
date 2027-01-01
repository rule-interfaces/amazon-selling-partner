#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Finances
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerFinancesContracts.API.Transactions.List.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerFinancesContracts.API.Transactions.List.route) }
            Self.record("AmazonSellingPartnerFinancesContracts.API.Balances.List.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerFinancesContracts.API.Balances.List.route) }
            Self.record("AmazonSellingPartnerFinancesContracts.API.Summary.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerFinancesContracts.API.Summary.Get.route) }
            Self.record("Amazon.`Selling Partner`.Finances.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.Finances.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.Finances.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.Finances.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.Finances.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Finances.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.Finances.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.Finances.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Finances.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
