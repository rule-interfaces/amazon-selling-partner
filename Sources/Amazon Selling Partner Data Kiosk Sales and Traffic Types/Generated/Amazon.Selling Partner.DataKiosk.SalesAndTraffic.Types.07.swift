public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic {
    public enum Query {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Query> {
    public func analytics<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Analytics> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Analytics>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Analytics, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Query, Value?> {
        .init("analytics_salesAndTraffic_2024_04_24", choosing: choose(.init())) { $0.optional }
    }
}

extension Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Query {
    public static var root: GraphQL.Root<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Query> {
        .init(
            .query,
            enumerations: [
                "AsinGranularity",
                "DateGranularity",
            ]
        )
    }
}
