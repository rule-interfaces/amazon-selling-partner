public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum UnitsWithValue {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.UnitsWithValue> {
    public var units: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.UnitsWithValue, Int64?> { .init("units") }

    public func value<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.UnitsWithValue, Value?> {
        .init("value", choosing: choose(.init())) { $0.optional }
    }
}
