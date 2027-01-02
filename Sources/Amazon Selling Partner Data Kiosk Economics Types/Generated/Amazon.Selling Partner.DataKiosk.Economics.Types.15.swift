public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum Sales {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Sales> {
    public func averageSellingPrice<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Sales, Value?> {
        .init("averageSellingPrice", choosing: choose(.init())) { $0.optional }
    }

    public func netProductSales<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Sales, Value> {
        .init("netProductSales", choosing: choose(.init())) { $0 }
    }

    public var netUnitsSold: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Sales, Int64> { .init("netUnitsSold") }

    public func orderedProductSales<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Sales, Value> {
        .init("orderedProductSales", choosing: choose(.init())) { $0 }
    }

    public func refundedProductSales<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.Economics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.Economics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Sales, Value> {
        .init("refundedProductSales", choosing: choose(.init())) { $0 }
    }

    public var unitsOrdered: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Sales, Int64> { .init("unitsOrdered") }

    public var unitsRefunded: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.Economics.Sales, Int64> { .init("unitsRefunded") }
}
