public import GraphQL_Interface
public import JSON
public import JSON_Decimal

extension Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic {
    public enum ByAsinTraffic {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic> {
    public var browserPageViews: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, Int64> { .init("browserPageViews") }

    public var browserPageViewsB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, Int64?> { .init("browserPageViewsB2B") }

    public var browserPageViewsPercentage: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, JSON.Decimal> { .init("browserPageViewsPercentage") }

    public var browserPageViewsPercentageB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, JSON.Decimal?> { .init("browserPageViewsPercentageB2B") }

    public var browserSessionPercentage: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, JSON.Decimal> { .init("browserSessionPercentage") }

    public var browserSessionPercentageB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, JSON.Decimal?> { .init("browserSessionPercentageB2B") }

    public var browserSessions: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, Int64> { .init("browserSessions") }

    public var browserSessionsB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, Int64?> { .init("browserSessionsB2B") }

    public var buyBoxPercentage: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, JSON.Decimal> { .init("buyBoxPercentage") }

    public var buyBoxPercentageB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, JSON.Decimal?> { .init("buyBoxPercentageB2B") }

    public var mobileAppPageViews: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, Int64> { .init("mobileAppPageViews") }

    public var mobileAppPageViewsB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, Int64?> { .init("mobileAppPageViewsB2B") }

    public var mobileAppPageViewsPercentage: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, JSON.Decimal> { .init("mobileAppPageViewsPercentage") }

    public var mobileAppPageViewsPercentageB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, JSON.Decimal?> { .init("mobileAppPageViewsPercentageB2B") }

    public var mobileAppSessionPercentage: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, JSON.Decimal> { .init("mobileAppSessionPercentage") }

    public var mobileAppSessionPercentageB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, JSON.Decimal?> { .init("mobileAppSessionPercentageB2B") }

    public var mobileAppSessions: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, Int64> { .init("mobileAppSessions") }

    public var mobileAppSessionsB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, Int64?> { .init("mobileAppSessionsB2B") }

    public var pageViews: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, Int64> { .init("pageViews") }

    public var pageViewsB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, Int64?> { .init("pageViewsB2B") }

    public var pageViewsPercentage: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, JSON.Decimal> { .init("pageViewsPercentage") }

    public var pageViewsPercentageB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, JSON.Decimal?> { .init("pageViewsPercentageB2B") }

    public var sessionPercentage: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, JSON.Decimal> { .init("sessionPercentage") }

    public var sessionPercentageB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, JSON.Decimal?> { .init("sessionPercentageB2B") }

    public var sessions: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, Int64> { .init("sessions") }

    public var sessionsB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, Int64?> { .init("sessionsB2B") }

    public var unitSessionPercentage: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, JSON.Decimal> { .init("unitSessionPercentage") }

    public var unitSessionPercentageB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByAsinTraffic, JSON.Decimal?> { .init("unitSessionPercentageB2B") }
}
