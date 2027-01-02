public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum Query {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Query> {
    public func analytics<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Analytics> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Analytics>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Analytics, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Query, Value?> {
        .init("analytics_sellerAnalytics_2025_03_31", choosing: choose(.init())) { $0.optional }
    }
}

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Query {
    public static var root: GraphQL.Root<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Query> {
        .init(
            .query,
            enumerations: [
                "DateGranularity"
            ]
        )
    }
}
