import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerSalesAndTrafficTrafficByAsin: Hashable, Sendable, JSON.Coded {
        @Named("browserSessions")
        public var browserSessions: Int64
        @Named("mobileAppSessions")
        public var mobileAppSessions: Int64
        public var sessions: Int64
        @Named("browserSessionPercentage")
        public var browserSessionPercentage: JSON.Decimal
        @Named("mobileAppSessionPercentage")
        public var mobileAppSessionPercentage: JSON.Decimal
        @Named("sessionPercentage")
        public var sessionPercentage: JSON.Decimal
        @Named("browserPageViews")
        public var browserPageViews: Int64
        @Named("mobileAppPageViews")
        public var mobileAppPageViews: Int64
        @Named("pageViews")
        public var pageViews: Int64
        @Named("browserPageViewsPercentage")
        public var browserPageViewsPercentage: JSON.Decimal
        @Named("mobileAppPageViewsPercentage")
        public var mobileAppPageViewsPercentage: JSON.Decimal
        @Named("pageViewsPercentage")
        public var pageViewsPercentage: JSON.Decimal
        @Named("buyBoxPercentage")
        public var buyBoxPercentage: JSON.Decimal
        @Named("unitSessionPercentage")
        public var unitSessionPercentage: JSON.Decimal
        @Named("browserSessionsB2B")
        public var browserSessionsB2B: Int64?
        @Named("mobileAppSessionsB2B")
        public var mobileAppSessionsB2B: Int64?
        @Named("sessionsB2B")
        public var sessionsB2B: Int64?
        @Named("browserSessionPercentageB2B")
        public var browserSessionPercentageB2B: JSON.Decimal?
        @Named("mobileAppSessionPercentageB2B")
        public var mobileAppSessionPercentageB2B: JSON.Decimal?
        @Named("sessionPercentageB2B")
        public var sessionPercentageB2B: JSON.Decimal?
        @Named("browserPageViewsB2B")
        public var browserPageViewsB2B: Int64?
        @Named("mobileAppPageViewsB2B")
        public var mobileAppPageViewsB2B: Int64?
        @Named("pageViewsB2B")
        public var pageViewsB2B: Int64?
        @Named("browserPageViewsPercentageB2B")
        public var browserPageViewsPercentageB2B: JSON.Decimal?
        @Named("mobileAppPageViewsPercentageB2B")
        public var mobileAppPageViewsPercentageB2B: JSON.Decimal?
        @Named("pageViewsPercentageB2B")
        public var pageViewsPercentageB2B: JSON.Decimal?
        @Named("buyBoxPercentageB2B")
        public var buyBoxPercentageB2B: JSON.Decimal?
        @Named("unitSessionPercentageB2B")
        public var unitSessionPercentageB2B: JSON.Decimal?

        public init(
            browserSessions: Int64,
            mobileAppSessions: Int64,
            sessions: Int64,
            browserSessionPercentage: JSON.Decimal,
            mobileAppSessionPercentage: JSON.Decimal,
            sessionPercentage: JSON.Decimal,
            browserPageViews: Int64,
            mobileAppPageViews: Int64,
            pageViews: Int64,
            browserPageViewsPercentage: JSON.Decimal,
            mobileAppPageViewsPercentage: JSON.Decimal,
            pageViewsPercentage: JSON.Decimal,
            buyBoxPercentage: JSON.Decimal,
            unitSessionPercentage: JSON.Decimal,
            browserSessionsB2B: Int64? = nil,
            mobileAppSessionsB2B: Int64? = nil,
            sessionsB2B: Int64? = nil,
            browserSessionPercentageB2B: JSON.Decimal? = nil,
            mobileAppSessionPercentageB2B: JSON.Decimal? = nil,
            sessionPercentageB2B: JSON.Decimal? = nil,
            browserPageViewsB2B: Int64? = nil,
            mobileAppPageViewsB2B: Int64? = nil,
            pageViewsB2B: Int64? = nil,
            browserPageViewsPercentageB2B: JSON.Decimal? = nil,
            mobileAppPageViewsPercentageB2B: JSON.Decimal? = nil,
            pageViewsPercentageB2B: JSON.Decimal? = nil,
            buyBoxPercentageB2B: JSON.Decimal? = nil,
            unitSessionPercentageB2B: JSON.Decimal? = nil
        ) {
            self.browserSessions = browserSessions
            self.mobileAppSessions = mobileAppSessions
            self.sessions = sessions
            self.browserSessionPercentage = browserSessionPercentage
            self.mobileAppSessionPercentage = mobileAppSessionPercentage
            self.sessionPercentage = sessionPercentage
            self.browserPageViews = browserPageViews
            self.mobileAppPageViews = mobileAppPageViews
            self.pageViews = pageViews
            self.browserPageViewsPercentage = browserPageViewsPercentage
            self.mobileAppPageViewsPercentage = mobileAppPageViewsPercentage
            self.pageViewsPercentage = pageViewsPercentage
            self.buyBoxPercentage = buyBoxPercentage
            self.unitSessionPercentage = unitSessionPercentage
            self.browserSessionsB2B = browserSessionsB2B
            self.mobileAppSessionsB2B = mobileAppSessionsB2B
            self.sessionsB2B = sessionsB2B
            self.browserSessionPercentageB2B = browserSessionPercentageB2B
            self.mobileAppSessionPercentageB2B = mobileAppSessionPercentageB2B
            self.sessionPercentageB2B = sessionPercentageB2B
            self.browserPageViewsB2B = browserPageViewsB2B
            self.mobileAppPageViewsB2B = mobileAppPageViewsB2B
            self.pageViewsB2B = pageViewsB2B
            self.browserPageViewsPercentageB2B = browserPageViewsPercentageB2B
            self.mobileAppPageViewsPercentageB2B = mobileAppPageViewsPercentageB2B
            self.pageViewsPercentageB2B = pageViewsPercentageB2B
            self.buyBoxPercentageB2B = buyBoxPercentageB2B
            self.unitSessionPercentageB2B = unitSessionPercentageB2B
        }
    }
}
