#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Invoices
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerInvoicesContracts.API.Attributes.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerInvoicesContracts.API.Attributes.Get.route) }
            Self.record("AmazonSellingPartnerInvoicesContracts.API.Documents.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerInvoicesContracts.API.Documents.Get.route) }
            Self.record("AmazonSellingPartnerInvoicesContracts.API.Exports.List.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerInvoicesContracts.API.Exports.List.route) }
            Self.record("AmazonSellingPartnerInvoicesContracts.API.Exports.Create.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerInvoicesContracts.API.Exports.Create.route) }
            Self.record("AmazonSellingPartnerInvoicesContracts.API.Exports.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerInvoicesContracts.API.Exports.Get.route) }
            Self.record("AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.GetQuery.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.GetQuery.route)
            }
            Self.record("AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Create.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.Create.route)
            }
            Self.record("AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.GetShipmentId.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerInvoicesContracts.API.GovernmentInvoiceRequests.GetShipmentId.route)
            }
            Self.record("AmazonSellingPartnerInvoicesContracts.API.Invoices.List.route", expected: 4) { Benchmark.consume(AmazonSellingPartnerInvoicesContracts.API.Invoices.List.route) }
            Self.record("AmazonSellingPartnerInvoicesContracts.API.Invoices.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerInvoicesContracts.API.Invoices.Get.route) }
            Self.record("Amazon.`Selling Partner`.Invoices.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.Invoices.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.Invoices.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.Invoices.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.Invoices.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Invoices.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.Invoices.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.Invoices.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Invoices.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
