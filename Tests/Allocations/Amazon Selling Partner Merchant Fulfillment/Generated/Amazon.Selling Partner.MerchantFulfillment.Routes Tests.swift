#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Merchant_Fulfillment
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerMerchantFulfillmentContracts.API.EligibleShippingServices.Get.route)
            }
            Self.record("AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Get.route)
            }
            Self.record("AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Cancel.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Cancel.route)
            }
            Self.record("AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Create.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerMerchantFulfillmentContracts.API.Shipments.Create.route)
            }
            Self.record("AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerMerchantFulfillmentContracts.API.AdditionalSellerInputs.Get.route)
            }
        }
    }
#endif
