public import GraphQL_Interface
public import JSON
public import JSON_Decimal

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum FloatWithBenchmarking {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking> {
    public var value: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, JSON.Decimal> { .init("value") }

    public func timeRangeBenchmarking<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.TimeRangeBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.TimeRangeBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.TimeRangeBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.FloatWithBenchmarking, Value?> {
        .init("timeRangeBenchmarking", choosing: choose(.init())) { $0.optional }
    }
}
