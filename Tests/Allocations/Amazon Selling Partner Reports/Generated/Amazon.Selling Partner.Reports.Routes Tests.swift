#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Reports
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerReportsContracts.API.Reports.List.route", expected: 6) { Benchmark.consume(AmazonSellingPartnerReportsContracts.API.Reports.List.route) }
            Self.record("AmazonSellingPartnerReportsContracts.API.Reports.Create.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerReportsContracts.API.Reports.Create.route) }
            Self.record("AmazonSellingPartnerReportsContracts.API.Reports.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerReportsContracts.API.Reports.Get.route) }
            Self.record("AmazonSellingPartnerReportsContracts.API.Reports.Cancel.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerReportsContracts.API.Reports.Cancel.route) }
            Self.record("AmazonSellingPartnerReportsContracts.API.Schedules.List.route", expected: 4) { Benchmark.consume(AmazonSellingPartnerReportsContracts.API.Schedules.List.route) }
            Self.record("AmazonSellingPartnerReportsContracts.API.Schedules.Create.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerReportsContracts.API.Schedules.Create.route) }
            Self.record("AmazonSellingPartnerReportsContracts.API.Schedules.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerReportsContracts.API.Schedules.Get.route) }
            Self.record("AmazonSellingPartnerReportsContracts.API.Schedules.Cancel.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerReportsContracts.API.Schedules.Cancel.route) }
            Self.record("AmazonSellingPartnerReportsContracts.API.Documents.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerReportsContracts.API.Documents.Get.route) }
            Self.record("Amazon.`Selling Partner`.Reports.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.Reports.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.Reports.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.Reports.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.Reports.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Reports.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.Reports.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.Reports.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Reports.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
