public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum SearchQueryMetrics {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SearchQueryMetrics> {
    public var queryKeyword: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SearchQueryMetrics, String?> { .init("queryKeyword") }

    public func priceAndCountMetrics<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.PriceAndCountMetrics> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.PriceAndCountMetrics>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.PriceAndCountMetrics, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.SearchQueryMetrics, Value?> {
        .init("priceAndCountMetrics", choosing: choose(.init())) { $0.optional }
    }
}
