#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Catalog_Items_Types
    import Benchmark
    import Byte
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Amazon.`Selling Partner`.CatalogItems.Indirect.init(_:)", expected: 1) { Benchmark.consume(Amazon.`Selling Partner`.CatalogItems.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Amazon.`Selling Partner`.CatalogItems.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Amazon.`Selling Partner`.CatalogItems.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Amazon.`Selling Partner`.CatalogItems.Indirect<Swift.Int64>.coder
                let value = Amazon.`Selling Partner`.CatalogItems.Indirect<Swift.Int64>(1)
                var buffer = Amazon.`Selling Partner`.CatalogItems.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Amazon.`Selling Partner`.CatalogItems.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
