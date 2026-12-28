#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Customer_Feedback
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Topics.Get.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Topics.Get.route)
            }
            Self.record("AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Trends.Get.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Trends.Get.route)
            }
            Self.record("AmazonSellingPartnerCustomerFeedbackContracts.API.Items.BrowseNode.Get.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerCustomerFeedbackContracts.API.Items.BrowseNode.Get.route)
            }
            Self.record("AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Get.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Get.route)
            }
            Self.record("AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Get.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Get.route)
            }
            Self.record("AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Returns.Topics.Get.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Returns.Topics.Get.route)
            }
            Self.record("AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Returns.Trends.Get.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Returns.Trends.Get.route)
            }
        }
    }
#endif
