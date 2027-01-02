public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum UnitsWithValueAndBenchmarking {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.UnitsWithValueAndBenchmarking> {
    public func unitsWithValue<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.UnitsWithValue> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.UnitsWithValue>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.UnitsWithValue, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.UnitsWithValueAndBenchmarking, Value> {
        .init("unitsWithValue", choosing: choose(.init())) { $0 }
    }

    public func unitsTimeRangeBenchmarking<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.TimeRangeBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.TimeRangeBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.TimeRangeBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.UnitsWithValueAndBenchmarking, Value?> {
        .init("unitsTimeRangeBenchmarking", choosing: choose(.init())) { $0.optional }
    }

    public func valueTimeRangeBenchmarking<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.TimeRangeBenchmarking> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.TimeRangeBenchmarking>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.TimeRangeBenchmarking, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.UnitsWithValueAndBenchmarking, Value?> {
        .init("valueTimeRangeBenchmarking", choosing: choose(.init())) { $0.optional }
    }
}
