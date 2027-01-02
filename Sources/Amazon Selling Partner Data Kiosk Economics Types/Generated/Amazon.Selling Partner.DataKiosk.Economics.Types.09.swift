public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum FeeComponent {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.FeeComponent> {
    public func aggregatedDetail<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.FeeComponent, Value> {
        .init("aggregatedDetail", choosing: choose(.init())) { $0 }
    }

    public var name: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.FeeComponent, String> { .init("name") }

    public func properties<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsProperty> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsProperty>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsProperty, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.FeeComponent, [Value?]?> {
        .init("properties", choosing: choose(.init())) { $0.optional.list.optional }
    }
}
