public import GraphQL_Interface
public import JSON
public import JSON_Decimal

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum Amount {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Amount> {
    public var amount: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Amount, JSON.Decimal> { .init("amount") }

    public var currencyCode: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.Amount, String> { .init("currencyCode") }
}
