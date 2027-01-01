#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Fulfillment_Outbound_V2020
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Preview.Get.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return.Run.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Return.Run.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Cancel.Run.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Cancel.Run.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Submit.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Status.Submit.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Create.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Create.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Get.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Update.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Update.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.DeliveryOffers.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.DeliveryOffers.Get.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Tracking.Get.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.ReturnReasonCodes.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.ReturnReasonCodes.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Features.Inventory.GetFeatureNameQuery.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Features.Inventory.GetFeatureNameQuery.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Features.Inventory.GetFeatureNameSellerSku.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Features.Inventory.GetFeatureNameSellerSku.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Features.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Features.List.route)
            }
        }
    }
#endif
