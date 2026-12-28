#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Catalog_Items_Types
    import Benchmark
    import Byte
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Amazon.SellingPartner.CatalogItems.Indirect.init(_:)", expected: 1) { Benchmark.consume(Amazon.SellingPartner.CatalogItems.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Amazon.SellingPartner.CatalogItems.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Amazon.SellingPartner.CatalogItems.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
        }
    }
#endif
