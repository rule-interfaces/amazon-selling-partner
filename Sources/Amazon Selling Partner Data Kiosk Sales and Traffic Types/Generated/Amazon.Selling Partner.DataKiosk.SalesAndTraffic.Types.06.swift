public import GraphQL_Interface
public import JSON
public import JSON_Decimal

extension Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic {
    public enum ByDateTraffic {}
}

extension GraphQL.Fields<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic> {
    public var averageOfferCount: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64> { .init("averageOfferCount") }

    public var averageParentItems: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64> { .init("averageParentItems") }

    public var browserPageViews: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64> { .init("browserPageViews") }

    public var browserPageViewsB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64?> { .init("browserPageViewsB2B") }

    public var browserSessions: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64> { .init("browserSessions") }

    public var browserSessionsB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64?> { .init("browserSessionsB2B") }

    public var buyBoxPercentage: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, JSON.Decimal> { .init("buyBoxPercentage") }

    public var buyBoxPercentageB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, JSON.Decimal?> { .init("buyBoxPercentageB2B") }

    public var feedbackReceived: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64> { .init("feedbackReceived") }

    public var feedbackReceivedB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64?> { .init("feedbackReceivedB2B") }

    public var mobileAppPageViews: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64> { .init("mobileAppPageViews") }

    public var mobileAppPageViewsB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64?> { .init("mobileAppPageViewsB2B") }

    public var mobileAppSessions: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64> { .init("mobileAppSessions") }

    public var mobileAppSessionsB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64?> { .init("mobileAppSessionsB2B") }

    public var negativeFeedbackReceived: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64> { .init("negativeFeedbackReceived") }

    public var negativeFeedbackReceivedB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64?> { .init("negativeFeedbackReceivedB2B") }

    public var orderItemSessionPercentage: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, JSON.Decimal> { .init("orderItemSessionPercentage") }

    public var orderItemSessionPercentageB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, JSON.Decimal?> { .init("orderItemSessionPercentageB2B") }

    public var pageViews: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64> { .init("pageViews") }

    public var pageViewsB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64?> { .init("pageViewsB2B") }

    public var receivedNegativeFeedbackRate: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, JSON.Decimal> { .init("receivedNegativeFeedbackRate") }

    public var receivedNegativeFeedbackRateB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, JSON.Decimal?> { .init("receivedNegativeFeedbackRateB2B") }

    public var sessions: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64> { .init("sessions") }

    public var sessionsB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, Int64?> { .init("sessionsB2B") }

    public var unitSessionPercentage: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, JSON.Decimal> { .init("unitSessionPercentage") }

    public var unitSessionPercentageB2B: GraphQL.Choice<Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.ByDateTraffic, JSON.Decimal?> { .init("unitSessionPercentageB2B") }
}
