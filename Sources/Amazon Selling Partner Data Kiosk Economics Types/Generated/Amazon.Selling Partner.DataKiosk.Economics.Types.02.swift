public import GraphQL_Interface
public import JSON
public import JSON_Decimal

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum AggregatedDetail {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail> {
    public func amount<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail, Value> {
        .init("amount", choosing: choose(.init())) { $0 }
    }

    public func amountPerUnit<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail, Value?> {
        .init("amountPerUnit", choosing: choose(.init())) { $0.optional }
    }

    public func amountPerUnitDelta<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail, Value?> {
        .init("amountPerUnitDelta", choosing: choose(.init())) { $0.optional }
    }

    public func promotionAmount<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail, Value> {
        .init("promotionAmount", choosing: choose(.init())) { $0 }
    }

    public var quantity: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail, JSON.Decimal?> { .init("quantity") }

    public func taxAmount<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail, Value> {
        .init("taxAmount", choosing: choose(.init())) { $0 }
    }

    public func totalAmount<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.AggregatedDetail, Value> {
        .init("totalAmount", choosing: choose(.init())) { $0 }
    }
}
