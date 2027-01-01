#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Tokens
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerTokensContracts.API.RestrictedDataToken.Create.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerTokensContracts.API.RestrictedDataToken.Create.route)
            }
        }
    }
#endif
