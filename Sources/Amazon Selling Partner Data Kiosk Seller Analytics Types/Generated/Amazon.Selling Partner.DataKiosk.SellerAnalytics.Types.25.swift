public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum SellerAnalyticsViewMetrics {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewMetrics> {
    public func sales<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Sales> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Sales>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Sales, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewMetrics, Value?> {
        .init("sales", choosing: choose(.init())) { $0.optional }
    }

    public func traffic<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Traffic> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Traffic>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Traffic, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewMetrics, Value?> {
        .init("traffic", choosing: choose(.init())) { $0.optional }
    }

    public func promotion<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Promotion, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewMetrics, Value?> {
        .init("promotion", choosing: choose(.init())) { $0.optional }
    }

    public func accountHealth<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AccountHealth, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewMetrics, Value?> {
        .init("accountHealth", choosing: choose(.init())) { $0.optional }
    }

    public func lending<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Lending> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Lending>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Lending, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewMetrics, Value?> {
        .init("lending", choosing: choose(.init())) { $0.optional }
    }

    public func search<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Search> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Search>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Search, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewMetrics, Value?> {
        .init("search", choosing: choose(.init())) { $0.optional }
    }

    public func reviews<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Reviews> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Reviews>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Reviews, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewMetrics, Value?> {
        .init("reviews", choosing: choose(.init())) { $0.optional }
    }

    public func defects<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Defects> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Defects>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Defects, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewMetrics, Value?> {
        .init("defects", choosing: choose(.init())) { $0.optional }
    }

    public func returns<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Returns> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Returns>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Returns, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SellerAnalyticsViewMetrics, Value?> {
        .init("returns", choosing: choose(.init())) { $0.optional }
    }
}
