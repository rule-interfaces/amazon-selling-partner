#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Messaging
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.List.route)
            }
            Self.record("AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Create.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Create.route)
            }
            Self.record("AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Get.route)
            }
            Self.record("AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Update.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations.Update.route)
            }
            Self.record("Amazon.`Selling Partner`.Messaging.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.Messaging.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.Messaging.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.Messaging.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.Messaging.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Messaging.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.Messaging.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.Messaging.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.Messaging.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
