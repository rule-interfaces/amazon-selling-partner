public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceAsinPageViewMetricsMarketplaceAsinPageViewMetrics: Hashable, Sendable, JSON.Coded {
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceId")
        public var marketplaceId: String
        public var asin: String
        @Named("pageViews")
        public var pageViews: Int64

        public init(startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, marketplaceId: String, asin: String, pageViews: Int64) {
            self.startTime = startTime
            self.endTime = endTime
            self.marketplaceId = marketplaceId
            self.asin = asin
            self.pageViews = pageViews
        }
    }
}
