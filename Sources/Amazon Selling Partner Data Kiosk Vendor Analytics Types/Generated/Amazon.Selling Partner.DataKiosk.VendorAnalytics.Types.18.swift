public import GraphQL_Interface
public import JSON
public import JSON_Decimal

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum Sourcing {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Sourcing> {
    public var confirmedUnits: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Sourcing, Int64?> { .init("confirmedUnits") }

    public var mostRecentSubmitted: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Sourcing, Int64?> { .init("mostRecentSubmitted") }

    public func netReceived<Value>(
        @GraphQL.Builder<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue> _ choose: (
            GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue>
        ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.UnitsWithValue, Value>
    ) -> GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Sourcing, Value?> {
        .init("netReceived", choosing: choose(.init())) { $0.optional }
    }

    public var openPurchaseOrderQuantity: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Sourcing, Int64?> { .init("openPurchaseOrderQuantity") }

    public var overallVendorLeadTime: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Sourcing, JSON.Decimal?> { .init("overallVendorLeadTime") }

    public var procurableProductOos: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Sourcing, JSON.Decimal?> { .init("procurableProductOOS") }

    public var receivedFillRate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Sourcing, JSON.Decimal?> { .init("receivedFillRate") }

    public var vendorConfirmationRate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Sourcing, JSON.Decimal?> { .init("vendorConfirmationRate") }
}
