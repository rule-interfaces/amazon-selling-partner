public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerSearchCatalogPerformanceSearchCatalogPerformanceData: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var asin: String
        @Named("impressionData")
        public var impressionData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceSearchCatalogPerformanceImpressionData
        @Named("clickData")
        public var clickData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceSearchCatalogPerformanceClickData
        @Named("cartAddData")
        public var cartAddData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceSearchCatalogPerformanceCartAddData
        @Named("purchaseData")
        public var purchaseData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceSearchCatalogPerformancePurchaseData

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            asin: String,
            impressionData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceSearchCatalogPerformanceImpressionData,
            clickData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceSearchCatalogPerformanceClickData,
            cartAddData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceSearchCatalogPerformanceCartAddData,
            purchaseData: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchCatalogPerformanceSearchCatalogPerformancePurchaseData
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.asin = asin
            self.impressionData = impressionData
            self.clickData = clickData
            self.cartAddData = cartAddData
            self.purchaseData = purchaseData
        }
    }
}
