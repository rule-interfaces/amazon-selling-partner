public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum NetProceeds {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.NetProceeds> {
    public func perUnit<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.NetProceeds, Value?> {
        .init("perUnit", choosing: choose(.init())) { $0.optional }
    }

    public func total<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.NetProceeds, Value?> {
        .init("total", choosing: choose(.init())) { $0.optional }
    }
}
