#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Orders_V0
    import Benchmark
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerOrdersV0Contracts.API.Orders.BuyerInfo.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerOrdersV0Contracts.API.Orders.BuyerInfo.Get.route)
            }
            Self.record("AmazonSellingPartnerOrdersV0Contracts.API.Orders.Address.Get.route", expected: 3) { Benchmark.consume(AmazonSellingPartnerOrdersV0Contracts.API.Orders.Address.Get.route) }
            Self.record("AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.BuyerInfo.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.BuyerInfo.Get.route)
            }
            Self.record("AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerOrdersV0Contracts.API.Orders.OrderItems.List.route)
            }
            Self.record("AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Get.route)
            }
            Self.record("AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Update.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Update.route)
            }
            Self.record("AmazonSellingPartnerOrdersV0Contracts.API.Orders.List.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerOrdersV0Contracts.API.Orders.List.route) }
            Self.record("AmazonSellingPartnerOrdersV0Contracts.API.Orders.Get.route", expected: 2) { Benchmark.consume(AmazonSellingPartnerOrdersV0Contracts.API.Orders.Get.route) }
            Self.record("AmazonSellingPartnerOrdersV0Contracts.API.Orders.UpdateShipmentStatus.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerOrdersV0Contracts.API.Orders.UpdateShipmentStatus.route)
            }
            Self.record("AmazonSellingPartnerOrdersV0Contracts.API.Orders.ConfirmShipment.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerOrdersV0Contracts.API.Orders.ConfirmShipment.route)
            }
            Self.record("Amazon.`Selling Partner`.OrdersV0.Joined.Fields.shape", expected: 2) { Benchmark.consume(Amazon.`Selling Partner`.OrdersV0.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Amazon.`Selling Partner`.OrdersV0.Joined.Fields.shape(in:)", expected: 2) {
                    Benchmark.consume(Amazon.`Selling Partner`.OrdersV0.Joined<Swift.Int64>.fields.shape(in: &trail))
                }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Amazon.`Selling Partner`.OrdersV0.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.OrdersV0.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Amazon.`Selling Partner`.OrdersV0.Joined<Swift.Int64> = [1, 2]
                Self.record("Amazon.`Selling Partner`.OrdersV0.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Amazon.`Selling Partner`.OrdersV0.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
