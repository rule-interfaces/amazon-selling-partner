public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum SellerAnalyticsViewGroupedBy {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewGroupedBy> {
    public func groupByKey<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.GroupByAttributes> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.GroupByAttributes>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.GroupByAttributes, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewGroupedBy, Value> {
        .init("groupByKey", choosing: choose(.init())) { $0 }
    }

    public func metrics<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewMetrics> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewMetrics>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewMetrics, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewGroupedBy, Value> {
        .init("metrics", choosing: choose(.init())) { $0 }
    }
}
