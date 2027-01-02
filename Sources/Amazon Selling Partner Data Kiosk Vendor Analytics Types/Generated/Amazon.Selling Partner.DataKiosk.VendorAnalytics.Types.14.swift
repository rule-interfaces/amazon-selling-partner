public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum Orders {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Orders> {
    public func netOrderedGms<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Orders, Value?> {
        .init("netOrderedGMS", choosing: choose(.init())) { $0.optional }
    }

    public func netShipmentGms<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Amount> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Amount>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Amount, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Orders, Value?> {
        .init("netShipmentGMS", choosing: choose(.init())) { $0.optional }
    }

    public func orderedUnitsWithRevenue<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Orders, Value?> {
        .init("orderedUnitsWithRevenue", choosing: choose(.init())) { $0.optional }
    }

    public var unfilledOrderedUnits: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Orders, Int64?> { .init("unfilledOrderedUnits") }
}
