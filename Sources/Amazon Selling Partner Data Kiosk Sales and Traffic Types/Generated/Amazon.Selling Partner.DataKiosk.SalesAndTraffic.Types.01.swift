public import GraphQL_Interface
public import JSON
public import JSON_Decimal

extension Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic {
    public enum Amount {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount> {
    public var amount: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount, JSON.Decimal> { .init("amount") }

    public var currencyCode: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.Amount, String> { .init("currencyCode") }
}
