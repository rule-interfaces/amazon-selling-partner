#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Listings_Restrictions
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.List.route)
            }
            Self.record("Amazon.`Selling Partner`.ListingsRestrictions.Joined.Fields.shape", expected: 2) {
                Benchmark.consume(Amazon.`Selling Partner`.ListingsRestrictions.Joined<Swift.Int64>.fields.shape)
            }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.ListingsRestrictions.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.ListingsRestrictions.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.ListingsRestrictions.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.ListingsRestrictions.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.ListingsRestrictions.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.ListingsRestrictions.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.ListingsRestrictions.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
