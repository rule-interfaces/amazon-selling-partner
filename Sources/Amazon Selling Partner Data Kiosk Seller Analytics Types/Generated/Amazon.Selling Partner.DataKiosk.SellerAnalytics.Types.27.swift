public import GraphQL_Interface
public import JSON
public import JSON_Decimal

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum TimeRangeBenchmarking {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.TimeRangeBenchmarking> {
    public var weekOverWeek: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.TimeRangeBenchmarking, JSON.Decimal?> { .init("weekOverWeek") }

    public var monthOverMonth: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.TimeRangeBenchmarking, JSON.Decimal?> { .init("monthOverMonth") }

    public var yearOverYear: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.TimeRangeBenchmarking, JSON.Decimal?> { .init("yearOverYear") }
}
