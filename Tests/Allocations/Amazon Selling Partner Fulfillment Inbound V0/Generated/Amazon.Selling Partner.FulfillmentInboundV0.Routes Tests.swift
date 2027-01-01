#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Fulfillment_Inbound_V0
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions.Get.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Labels.Get.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.BillOfLading.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.BillOfLading.Get.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Items.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Items.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.List.route)
            }
            Self.record("Amazon.`Selling Partner`.FulfillmentInboundV0.Joined.Fields.shape", expected: 2) {
                Benchmark.consume(Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<Swift.Int64>.fields.shape)
            }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.FulfillmentInboundV0.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.FulfillmentInboundV0.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.FulfillmentInboundV0.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
