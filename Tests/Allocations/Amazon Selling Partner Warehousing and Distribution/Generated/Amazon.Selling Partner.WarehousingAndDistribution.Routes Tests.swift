#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Warehousing_and_Distribution
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Create.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Create.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Get.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Update.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Update.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Cancel.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Cancel.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Confirm.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundOrders.Confirm.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels.Get.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels.Get.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.LabelPageTypes.List.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.LabelPageTypes.List.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport.Update.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport.Update.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Get.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.List.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Check.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundEligibility.Check.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.List.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.List.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Create.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Create.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Get.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Update.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Update.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Confirm.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Confirm.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.List.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Create.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Create.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Get.route)
            }
            Self.record("AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Confirm.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Confirm.route)
            }
        }
    }
#endif
