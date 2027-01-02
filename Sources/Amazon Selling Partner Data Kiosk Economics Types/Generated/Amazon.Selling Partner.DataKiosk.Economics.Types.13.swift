public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum PerUnitCost {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.PerUnitCost> {
    public func costOfGoodsSold<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.PerUnitCost, Value?> {
        .init("costOfGoodsSold", choosing: choose(.init())) { $0.optional }
    }

    public func fbaCost<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.FbaPerUnitCost> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.FbaPerUnitCost>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.FbaPerUnitCost, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.PerUnitCost, Value?> {
        .init("fbaCost", choosing: choose(.init())) { $0.optional }
    }

    public func mfnCost<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.MfnPerUnitCost> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.MfnPerUnitCost>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.MfnPerUnitCost, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.PerUnitCost, Value?> {
        .init("mfnCost", choosing: choose(.init())) { $0.optional }
    }

    public func miscellaneousCost<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.PerUnitCost, Value?> {
        .init("miscellaneousCost", choosing: choose(.init())) { $0.optional }
    }
}
