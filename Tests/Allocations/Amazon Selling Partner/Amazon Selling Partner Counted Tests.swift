#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner
    import Benchmark
    import Byte
    import Testing

    extension Allocations {
        @Test
        func `A refusal, read and written`() throws {
            let body = #"{"errors":[{"code":"QuotaExceeded","message":"You exceeded your quota."}]}"#
            var refused = HTTP.Router.Response(status: .badRequest, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            refused.headers.append(.init(name: .init(unchecked: "x-amzn-RateLimit-Limit"), value: .init(unchecked: "0.0167")))
            var first = refused
            let failure = try Amazon.SellingPartner.Failure.refusal.parse(&first)
            Self.record("Amazon.SellingPartner.Failure.Refusal.parse(_:)", expected: 3) {
                var response = refused
                do throws(HTTP.Router.Error) {
                    Benchmark.consume(try Amazon.SellingPartner.Failure.refusal.parse(&response))
                } catch {}
            }
            Self.record("Amazon.SellingPartner.Failure.Refusal.serialize(_:into:)", expected: 7) {
                var response = HTTP.Router.Response(status: .ok)
                do throws(HTTP.Router.Error) {
                    try Amazon.SellingPartner.Failure.refusal.serialize(failure, into: &response)
                    Benchmark.consume(response)
                } catch {}
            }
        }
    }
#endif
