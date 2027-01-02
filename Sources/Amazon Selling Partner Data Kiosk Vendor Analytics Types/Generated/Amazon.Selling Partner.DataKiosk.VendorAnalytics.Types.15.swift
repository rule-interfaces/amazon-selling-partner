public import GraphQL_Interface
public import JSON
public import JSON_Decimal

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum ProductAvailability {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ProductAvailability> {
    public func aged90DaysSellableInventory<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ProductAvailability, Value?> {
        .init("aged90DaysSellableInventory", choosing: choose(.init())) { $0.optional }
    }

    public var sellThroughRate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ProductAvailability, JSON.Decimal?> { .init("sellThroughRate") }

    public var sellableInTransitInventory: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ProductAvailability, Int64?> { .init("sellableInTransitInventory") }

    public func sellableOnHandInventory<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ProductAvailability, Value?> {
        .init("sellableOnHandInventory", choosing: choose(.init())) { $0.optional }
    }

    public var sourceableRoos: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ProductAvailability, JSON.Decimal?> { .init("sourceableROOS") }

    public var ultraFastTrack: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ProductAvailability, JSON.Decimal?> { .init("ultraFastTrack") }

    public func unhealthyInventory<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ProductAvailability, Value?> {
        .init("unhealthyInventory", choosing: choose(.init())) { $0.optional }
    }

    public var unsellableInTransitInventory: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ProductAvailability, Int64?> { .init("unsellableInTransitInventory") }

    public func unsellableOnHandInventory<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ProductAvailability, Value?> {
        .init("unsellableOnHandInventory", choosing: choose(.init())) { $0.optional }
    }
}
