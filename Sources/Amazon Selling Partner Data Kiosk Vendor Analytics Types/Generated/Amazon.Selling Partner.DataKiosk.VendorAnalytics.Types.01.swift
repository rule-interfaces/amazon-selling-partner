public import GraphQL_Interface
public import JSON
public import JSON_Decimal

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum Amount {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Amount> {
    public var amount: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Amount, JSON.Decimal> { .init("amount") }

    public var currencyCode: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Amount, String> { .init("currencyCode") }
}
