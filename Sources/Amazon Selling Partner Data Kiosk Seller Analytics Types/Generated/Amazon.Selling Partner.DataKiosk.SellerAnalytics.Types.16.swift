public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum ReturnDefectTopicMetrics {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.ReturnDefectTopicMetrics> {
    public var returnDefectTopic: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.ReturnDefectTopicMetrics, String?> { .init("returnDefectTopic") }

    public func returnDefectFrequency<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.ReturnDefectTopicMetrics, Value?> {
        .init("returnDefectFrequency", choosing: choose(.init())) { $0.optional }
    }

    public func returnDefectContribution<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.ReturnDefectTopicMetrics, Value?> {
        .init("returnDefectContribution", choosing: choose(.init())) { $0.optional }
    }

    public var returnDefectRecommendations: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.ReturnDefectTopicMetrics, String?> { .init("returnDefectRecommendations") }
}
