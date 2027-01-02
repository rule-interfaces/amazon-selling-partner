public import GraphQL_Interface

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum ForecastedDemandStatistic {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ForecastedDemandStatistic> {
    public var mean: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ForecastedDemandStatistic, Int64?> { .init("mean") }

    public var p70: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ForecastedDemandStatistic, Int64?> { .init("p70") }

    public var p80: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ForecastedDemandStatistic, Int64?> { .init("p80") }

    public var p90: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.ForecastedDemandStatistic, Int64?> { .init("p90") }
}
