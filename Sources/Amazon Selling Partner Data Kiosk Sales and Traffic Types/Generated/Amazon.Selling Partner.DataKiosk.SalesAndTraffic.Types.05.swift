public import GraphQL_Interface
public import JSON
public import JSON_Decimal

extension Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic {
    public enum ByDateSales {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales> {
    public func averageSalesPerOrderItem<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Value> {
        .init("averageSalesPerOrderItem", choosing: choose(.init())) { $0 }
    }

    public func averageSalesPerOrderItemB2B<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Value?> {
        .init("averageSalesPerOrderItemB2B", choosing: choose(.init())) { $0.optional }
    }

    public func averageSellingPrice<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Value> {
        .init("averageSellingPrice", choosing: choose(.init())) { $0 }
    }

    public func averageSellingPriceB2B<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Value?> {
        .init("averageSellingPriceB2B", choosing: choose(.init())) { $0.optional }
    }

    public var averageUnitsPerOrderItem: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, JSON.Decimal> { .init("averageUnitsPerOrderItem") }

    public var averageUnitsPerOrderItemB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, JSON.Decimal?> { .init("averageUnitsPerOrderItemB2B") }

    public func claimsAmount<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Value> {
        .init("claimsAmount", choosing: choose(.init())) { $0 }
    }

    public func claimsAmountB2B<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Value?> {
        .init("claimsAmountB2B", choosing: choose(.init())) { $0.optional }
    }

    public var claimsGranted: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Int64> { .init("claimsGranted") }

    public var claimsGrantedB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Int64?> { .init("claimsGrantedB2B") }

    public func orderedProductSales<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Value> {
        .init("orderedProductSales", choosing: choose(.init())) { $0 }
    }

    public func orderedProductSalesB2B<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Value?> {
        .init("orderedProductSalesB2B", choosing: choose(.init())) { $0.optional }
    }

    public var ordersShipped: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Int64> { .init("ordersShipped") }

    public var ordersShippedB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Int64?> { .init("ordersShippedB2B") }

    public var refundRate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, JSON.Decimal> { .init("refundRate") }

    public var refundRateB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, JSON.Decimal?> { .init("refundRateB2B") }

    public func shippedProductSales<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Value> {
        .init("shippedProductSales", choosing: choose(.init())) { $0 }
    }

    public func shippedProductSalesB2B<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Value?> {
        .init("shippedProductSalesB2B", choosing: choose(.init())) { $0.optional }
    }

    public var totalOrderItems: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Int64> { .init("totalOrderItems") }

    public var totalOrderItemsB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Int64?> { .init("totalOrderItemsB2B") }

    public var unitsOrdered: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Int64> { .init("unitsOrdered") }

    public var unitsOrderedB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Int64?> { .init("unitsOrderedB2B") }

    public var unitsRefunded: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Int64> { .init("unitsRefunded") }

    public var unitsRefundedB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Int64?> { .init("unitsRefundedB2B") }

    public var unitsShipped: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Int64> { .init("unitsShipped") }

    public var unitsShippedB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateSales, Int64?> { .init("unitsShippedB2B") }
}
