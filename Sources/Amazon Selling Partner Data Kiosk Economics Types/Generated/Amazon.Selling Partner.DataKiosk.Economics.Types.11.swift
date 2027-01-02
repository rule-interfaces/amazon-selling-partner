public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum MfnPerUnitCost {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.MfnPerUnitCost> {
    public func fulfillmentCost<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.MfnPerUnitCost, Value?> {
        .init("fulfillmentCost", choosing: choose(.init())) { $0.optional }
    }

    public func storageCost<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.MfnPerUnitCost, Value?> {
        .init("storageCost", choosing: choose(.init())) { $0.optional }
    }
}
