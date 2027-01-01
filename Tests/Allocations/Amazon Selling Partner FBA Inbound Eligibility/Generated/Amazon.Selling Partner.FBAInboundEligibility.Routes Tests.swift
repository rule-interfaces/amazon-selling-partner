#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_FBA_Inbound_Eligibility
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Get.route)
            }
            Self.record("Amazon.`Selling Partner`.FBAInboundEligibility.Joined.Fields.shape", expected: 2) {
                Benchmark.consume(Amazon.`Selling Partner`.FBAInboundEligibility.Joined<Swift.Int64>.fields.shape)
            }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.FBAInboundEligibility.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.FBAInboundEligibility.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.FBAInboundEligibility.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.FBAInboundEligibility.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.FBAInboundEligibility.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.FBAInboundEligibility.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.FBAInboundEligibility.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
