public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerSearchQueryPerformanceSearchQueryPerformanceData: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var asin: String
        @Named("searchQueryData")
        public var searchQueryData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceSearchQueryData
        @Named("impressionData")
        public var impressionData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceSearchQueryPerformanceImpressionData
        @Named("clickData")
        public var clickData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceSearchQueryPerformanceClickData
        @Named("cartAddData")
        public var cartAddData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceSearchQueryPerformanceCartAddData
        @Named("purchaseData")
        public var purchaseData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceSearchQueryPerformancePurchaseData

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            asin: String,
            searchQueryData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceSearchQueryData,
            impressionData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceSearchQueryPerformanceImpressionData,
            clickData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceSearchQueryPerformanceClickData,
            cartAddData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceSearchQueryPerformanceCartAddData,
            purchaseData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceSearchQueryPerformancePurchaseData
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.asin = asin
            self.searchQueryData = searchQueryData
            self.impressionData = impressionData
            self.clickData = clickData
            self.cartAddData = cartAddData
            self.purchaseData = purchaseData
        }
    }
}
