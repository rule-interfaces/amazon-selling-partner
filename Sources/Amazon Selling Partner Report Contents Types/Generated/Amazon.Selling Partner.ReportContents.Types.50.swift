public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndUserDataAsinMetrics: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("marketplaceId")
        public var marketplaceId: String
        public var asin: String
        @Named("pageViews")
        public var pageViews: Int64?
        public var gms: JSON.Decimal?
        @Named("currencyCode")
        public var currencyCode: String?

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            marketplaceId: String,
            asin: String,
            pageViews: Int64? = nil,
            gms: JSON.Decimal? = nil,
            currencyCode: String? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.marketplaceId = marketplaceId
            self.asin = asin
            self.pageViews = pageViews
            self.gms = gms
            self.currencyCode = currencyCode
        }
    }
}
