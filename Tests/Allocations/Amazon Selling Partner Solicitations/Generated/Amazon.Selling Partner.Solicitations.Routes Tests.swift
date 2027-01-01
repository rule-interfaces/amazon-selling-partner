#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Solicitations
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback.Run.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback.Run.route)
            }
            Self.record("AmazonSellingPartnerSolicitationsContracts.API.Orders.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerSolicitationsContracts.API.Orders.Get.route) }
            Self.record("Amazon.`Selling Partner`.Solicitations.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.Solicitations.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.Solicitations.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.Solicitations.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.Solicitations.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Solicitations.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.Solicitations.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.Solicitations.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Solicitations.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
