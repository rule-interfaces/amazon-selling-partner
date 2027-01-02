public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum Defects {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Defects> {
    public func topics<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.ReturnDefectTopicMetrics> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.ReturnDefectTopicMetrics>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.ReturnDefectTopicMetrics, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Defects, [Value?]?> {
        .init("topics", choosing: choose(.init())) { $0.optional.list.optional }
    }

    public func totalDefectFrequency<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Defects, Value?> {
        .init("totalDefectFrequency", choosing: choose(.init())) { $0.optional }
    }
}
