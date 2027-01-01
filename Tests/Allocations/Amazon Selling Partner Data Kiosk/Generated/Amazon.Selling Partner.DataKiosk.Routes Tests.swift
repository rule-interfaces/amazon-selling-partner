#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Data_Kiosk
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerDataKioskContracts.API.Queries.List.route", expected: 4) { Benchmark.consume(AmazonSellingPartnerDataKioskContracts.API.Queries.List.route) }
            Self.record("AmazonSellingPartnerDataKioskContracts.API.Queries.Create.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerDataKioskContracts.API.Queries.Create.route) }
            Self.record("AmazonSellingPartnerDataKioskContracts.API.Queries.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerDataKioskContracts.API.Queries.Get.route) }
            Self.record("AmazonSellingPartnerDataKioskContracts.API.Queries.Cancel.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerDataKioskContracts.API.Queries.Cancel.route) }
            Self.record("AmazonSellingPartnerDataKioskContracts.API.Documents.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerDataKioskContracts.API.Documents.Get.route) }
            Self.record("Amazon.`Selling Partner`.DataKiosk.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.DataKiosk.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.DataKiosk.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.DataKiosk.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.DataKiosk.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.DataKiosk.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.DataKiosk.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.DataKiosk.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.DataKiosk.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
