public import GraphQL_Interface
public import JSON
public import JSON_Decimal

extension Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic {
    public enum ByAsinSales {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales> {
    public func orderedProductSales<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, Value> {
        .init("orderedProductSales", choosing: choose(.init())) { $0 }
    }

    public func orderedProductSalesB2B<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, Value?> {
        .init("orderedProductSalesB2B", choosing: choose(.init())) { $0.optional }
    }

    public var ordersShipped: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, Int64> { .init("ordersShipped") }

    public var ordersShippedB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, Int64?> { .init("ordersShippedB2B") }

    public var refundRate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, JSON.Decimal> { .init("refundRate") }

    public var refundRateB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, JSON.Decimal?> { .init("refundRateB2B") }

    public func shippedProductSales<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, Value> {
        .init("shippedProductSales", choosing: choose(.init())) { $0 }
    }

    public func shippedProductSalesB2B<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, Value?> {
        .init("shippedProductSalesB2B", choosing: choose(.init())) { $0.optional }
    }

    public var totalOrderItems: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, Int64> { .init("totalOrderItems") }

    public var totalOrderItemsB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, Int64?> { .init("totalOrderItemsB2B") }

    public var unitsOrdered: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, Int64> { .init("unitsOrdered") }

    public var unitsOrderedB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, Int64?> { .init("unitsOrderedB2B") }

    public var unitsRefunded: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, Int64> { .init("unitsRefunded") }

    public var unitsRefundedB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, Int64?> { .init("unitsRefundedB2B") }

    public var unitsShipped: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, Int64> { .init("unitsShipped") }

    public var unitsShippedB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinSales, Int64?> { .init("unitsShippedB2B") }
}
