public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum ManufacturingViewMetricsGroupedBy {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetricsGroupedBy> {
    public func groupByKey<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.GroupByAttributes, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetricsGroupedBy, Value> {
        .init("groupByKey", choosing: choose(.init())) { $0 }
    }

    public func metrics<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetrics> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetrics>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetrics, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetricsGroupedBy, Value> {
        .init("metrics", choosing: choose(.init())) { $0 }
    }
}
