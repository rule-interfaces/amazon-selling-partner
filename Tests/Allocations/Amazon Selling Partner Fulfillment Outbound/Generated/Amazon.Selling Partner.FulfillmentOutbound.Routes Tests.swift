#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Fulfillment_Outbound
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Get.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Get.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Cancel.Run.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Cancel.Run.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Update.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Status.Update.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Packages.Update.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Packages.Update.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Get.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Update.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Update.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Create.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Create.route)
            }
        }
    }
#endif
