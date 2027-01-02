public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum CountMetrics {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.CountMetrics> {
    public func shippingClick<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.CountMetrics, Value?> {
        .init("shippingClick", choosing: choose(.init())) { $0.optional }
    }

    public func shippingCartAdd<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.CountMetrics, Value?> {
        .init("shippingCartAdd", choosing: choose(.init())) { $0.optional }
    }

    public func shippingPurchase<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.CountMetrics, Value?> {
        .init("shippingPurchase", choosing: choose(.init())) { $0.optional }
    }

    public func shippingImpression<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.IntWithBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.CountMetrics, Value?> {
        .init("shippingImpression", choosing: choose(.init())) { $0.optional }
    }
}
