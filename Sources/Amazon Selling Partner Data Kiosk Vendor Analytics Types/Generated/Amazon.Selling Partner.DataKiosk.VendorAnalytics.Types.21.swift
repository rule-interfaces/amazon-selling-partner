public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum SourcingViewMetricsGroupedBy {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingViewMetricsGroupedBy> {
    public func groupByKey<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingViewMetricsGroupedBy, Value> {
        .init("groupByKey", choosing: choose(.init())) { $0 }
    }

    public func metrics<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingViewMetrics> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingViewMetrics>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingViewMetrics, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.SourcingViewMetricsGroupedBy, Value> {
        .init("metrics", choosing: choose(.init())) { $0 }
    }
}
