#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Action_Plans
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerActionPlansContracts.API.Plans.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerActionPlansContracts.API.Plans.Get.route) }
            Self.record("AmazonSellingPartnerActionPlansContracts.API.Plans.List.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerActionPlansContracts.API.Plans.List.route) }
            Self.record("AmazonSellingPartnerActionPlansContracts.API.Plans.Create.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerActionPlansContracts.API.Plans.Create.route) }
            Self.record("Amazon.SellingPartner.ActionPlans.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.SellingPartner.ActionPlans.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.SellingPartner.ActionPlans.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.SellingPartner.ActionPlans.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.SellingPartner.ActionPlans.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.SellingPartner.ActionPlans.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.SellingPartner.ActionPlans.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.SellingPartner.ActionPlans.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.SellingPartner.ActionPlans.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
