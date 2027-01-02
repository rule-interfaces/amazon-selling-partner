public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum ManufacturingViewMetrics {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetrics> {
    public func costs<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Costs> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Costs>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Costs, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetrics, Value?> {
        .init("costs", choosing: choose(.init())) { $0.optional }
    }

    public func customerSatisfaction<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerSatisfaction> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerSatisfaction>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.CustomerSatisfaction, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetrics, Value?> {
        .init("customerSatisfaction", choosing: choose(.init())) { $0.optional }
    }

    public func forecasting<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ForecastedDemandWeekly> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ForecastedDemandWeekly>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ForecastedDemandWeekly, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetrics, [Value?]?> {
        .init("forecasting", choosing: choose(.init())) { $0.optional.list.optional }
    }

    public func orders<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Orders> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Orders>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Orders, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetrics, Value?> {
        .init("orders", choosing: choose(.init())) { $0.optional }
    }

    public func productAvailability<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ProductAvailability> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ProductAvailability>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ProductAvailability, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetrics, Value?> {
        .init("productAvailability", choosing: choose(.init())) { $0.optional }
    }

    public func shippedOrders<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ShippedOrders> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ShippedOrders>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ShippedOrders, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetrics, Value?> {
        .init("shippedOrders", choosing: choose(.init())) { $0.optional }
    }

    public func sourcing<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Sourcing> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Sourcing>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Sourcing, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetrics, Value?> {
        .init("sourcing", choosing: choose(.init())) { $0.optional }
    }

    public func traffic<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Traffic> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Traffic>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Traffic, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ManufacturingViewMetrics, Value?> {
        .init("traffic", choosing: choose(.init())) { $0.optional }
    }
}
