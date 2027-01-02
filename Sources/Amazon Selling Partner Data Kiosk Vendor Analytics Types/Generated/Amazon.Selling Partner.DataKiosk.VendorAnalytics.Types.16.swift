public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum Query {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Query> {
    public func analytics<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Analytics> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Analytics>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Analytics, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Query, Value?> {
        .init("analytics_vendorAnalytics_2024_09_30", choosing: choose(.init())) { $0.optional }
    }
}

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Query {
    public static var root: GraphQL.Root<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Query> {
        .init(
            .query,
            enumerations: [
                "DateGranularity"
            ]
        )
    }
}
