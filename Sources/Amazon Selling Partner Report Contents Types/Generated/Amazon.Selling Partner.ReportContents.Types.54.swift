import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerSalesAndTrafficTrafficByDate: Hashable, Sendable, JSON.Coded {
        @Named("mobileAppPageViews")
        public var mobileAppPageViews: Int64
        @Named("pageViews")
        public var pageViews: Int64
        @Named("browserSessions")
        public var browserSessions: Int64
        @Named("mobileAppSessions")
        public var mobileAppSessions: Int64
        public var sessions: Int64
        @Named("buyBoxPercentage")
        public var buyBoxPercentage: JSON.Decimal
        @Named("orderItemSessionPercentage")
        public var orderItemSessionPercentage: JSON.Decimal
        @Named("unitSessionPercentage")
        public var unitSessionPercentage: JSON.Decimal
        @Named("averageOfferCount")
        public var averageOfferCount: Int64
        @Named("averageParentItems")
        public var averageParentItems: Int64
        @Named("feedbackReceived")
        public var feedbackReceived: Int64
        @Named("negativeFeedbackReceived")
        public var negativeFeedbackReceived: Int64
        @Named("receivedNegativeFeedbackRate")
        public var receivedNegativeFeedbackRate: JSON.Decimal
        @Named("browserPageViews")
        public var browserPageViews: Int64?
        @Named("browserPageViewsB2B")
        public var browserPageViewsB2B: Int64?
        @Named("mobileAppPageViewsB2B")
        public var mobileAppPageViewsB2B: Int64?
        @Named("pageViewsB2B")
        public var pageViewsB2B: Int64?
        @Named("browserSessionsB2B")
        public var browserSessionsB2B: Int64?
        @Named("mobileAppSessionsB2B")
        public var mobileAppSessionsB2B: Int64?
        @Named("sessionsB2B")
        public var sessionsB2B: Int64?
        @Named("buyBoxPercentageB2B")
        public var buyBoxPercentageB2B: JSON.Decimal?
        @Named("orderItemSessionPercentageB2B")
        public var orderItemSessionPercentageB2B: JSON.Decimal?
        @Named("unitSessionPercentageB2B")
        public var unitSessionPercentageB2B: JSON.Decimal?

        public init(
            mobileAppPageViews: Int64,
            pageViews: Int64,
            browserSessions: Int64,
            mobileAppSessions: Int64,
            sessions: Int64,
            buyBoxPercentage: JSON.Decimal,
            orderItemSessionPercentage: JSON.Decimal,
            unitSessionPercentage: JSON.Decimal,
            averageOfferCount: Int64,
            averageParentItems: Int64,
            feedbackReceived: Int64,
            negativeFeedbackReceived: Int64,
            receivedNegativeFeedbackRate: JSON.Decimal,
            browserPageViews: Int64? = nil,
            browserPageViewsB2B: Int64? = nil,
            mobileAppPageViewsB2B: Int64? = nil,
            pageViewsB2B: Int64? = nil,
            browserSessionsB2B: Int64? = nil,
            mobileAppSessionsB2B: Int64? = nil,
            sessionsB2B: Int64? = nil,
            buyBoxPercentageB2B: JSON.Decimal? = nil,
            orderItemSessionPercentageB2B: JSON.Decimal? = nil,
            unitSessionPercentageB2B: JSON.Decimal? = nil
        ) {
            self.mobileAppPageViews = mobileAppPageViews
            self.pageViews = pageViews
            self.browserSessions = browserSessions
            self.mobileAppSessions = mobileAppSessions
            self.sessions = sessions
            self.buyBoxPercentage = buyBoxPercentage
            self.orderItemSessionPercentage = orderItemSessionPercentage
            self.unitSessionPercentage = unitSessionPercentage
            self.averageOfferCount = averageOfferCount
            self.averageParentItems = averageParentItems
            self.feedbackReceived = feedbackReceived
            self.negativeFeedbackReceived = negativeFeedbackReceived
            self.receivedNegativeFeedbackRate = receivedNegativeFeedbackRate
            self.browserPageViews = browserPageViews
            self.browserPageViewsB2B = browserPageViewsB2B
            self.mobileAppPageViewsB2B = mobileAppPageViewsB2B
            self.pageViewsB2B = pageViewsB2B
            self.browserSessionsB2B = browserSessionsB2B
            self.mobileAppSessionsB2B = mobileAppSessionsB2B
            self.sessionsB2B = sessionsB2B
            self.buyBoxPercentageB2B = buyBoxPercentageB2B
            self.orderItemSessionPercentageB2B = orderItemSessionPercentageB2B
            self.unitSessionPercentageB2B = unitSessionPercentageB2B
        }
    }
}
