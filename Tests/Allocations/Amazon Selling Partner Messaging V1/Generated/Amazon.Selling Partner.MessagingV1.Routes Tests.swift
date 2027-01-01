#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Messaging_V1
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmCustomizationDetails.Run.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmCustomizationDetails.Run.route)
            }
            Self.record("AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmDeliveryDetails.Run.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmDeliveryDetails.Run.route)
            }
            Self.record("AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.LegalDisclosure.Run.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.LegalDisclosure.Run.route)
            }
            Self.record("AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmOrderDetails.Run.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmOrderDetails.Run.route)
            }
            Self.record("AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmServiceDetails.Run.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmServiceDetails.Run.route)
            }
            Self.record("AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.Run.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.Run.route)
            }
            Self.record("AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.DigitalAccessKey.Run.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.DigitalAccessKey.Run.route)
            }
            Self.record("AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.UnexpectedProblem.Run.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.UnexpectedProblem.Run.route)
            }
            Self.record("AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Invoice.Run.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Invoice.Run.route)
            }
            Self.record("AmazonSellingPartnerMessagingV1Contracts.API.Orders.Attributes.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerMessagingV1Contracts.API.Orders.Attributes.Get.route)
            }
            Self.record("AmazonSellingPartnerMessagingV1Contracts.API.Orders.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerMessagingV1Contracts.API.Orders.Get.route) }
            Self.record("Amazon.`Selling Partner`.MessagingV1.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.MessagingV1.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.MessagingV1.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.MessagingV1.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.MessagingV1.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.MessagingV1.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.MessagingV1.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.MessagingV1.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.MessagingV1.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
