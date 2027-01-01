#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_A_Plus_Content
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.List.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.List.route)
            }
            Self.record("AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Replace.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Asins.Replace.route)
            }
            Self.record("AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.List.route)
            }
            Self.record("AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Create.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Create.route)
            }
            Self.record("AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Get.route", expected: 5) {
                Benchmark.consume(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Get.route)
            }
            Self.record("AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Update.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Update.route)
            }
            Self.record("AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Submit.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Submit.route)
            }
            Self.record("AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Suspend.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Suspend.route)
            }
            Self.record("AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Validate.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerAPlusContentContracts.API.ContentAsinValidations.Validate.route)
            }
            Self.record("AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerAPlusContentContracts.API.ContentPublishRecords.List.route)
            }
            Self.record("AmazonSellingPartnerAPlusContentContracts.API.Media.Create.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerAPlusContentContracts.API.Media.Create.route) }
            Self.record("AmazonSellingPartnerAPlusContentContracts.API.Media.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerAPlusContentContracts.API.Media.Get.route) }
            Self.record("AmazonSellingPartnerAPlusContentContracts.API.Media.Update.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerAPlusContentContracts.API.Media.Update.route) }
            Self.record("Amazon.`Selling Partner`.APlusContent.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.APlusContent.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.APlusContent.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.APlusContent.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.APlusContent.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.APlusContent.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.APlusContent.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.APlusContent.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.APlusContent.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
