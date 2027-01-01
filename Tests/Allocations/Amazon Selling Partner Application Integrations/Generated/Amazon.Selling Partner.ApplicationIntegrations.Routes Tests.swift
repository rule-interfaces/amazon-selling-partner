#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Application_Integrations
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.Run.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.Run.route)
            }
            Self.record("AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Create.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Create.route)
            }
            Self.record("AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.RecordFeedback.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.RecordFeedback.route)
            }
        }
    }
#endif
