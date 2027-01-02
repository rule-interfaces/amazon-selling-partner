public import GraphQL_Interface
public import JSON
public import JSON_Decimal

extension Amazon.`Selling Partner`.DataKiosk.VendorAnalytics {
    public enum Traffic {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Traffic> {
    public var glanceViews: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Traffic, Int64?> { .init("glanceViews") }

    public var lostFeaturedOffer: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.VendorAnalytics.Traffic, JSON.Decimal?> { .init("lostFeaturedOffer") }
}
