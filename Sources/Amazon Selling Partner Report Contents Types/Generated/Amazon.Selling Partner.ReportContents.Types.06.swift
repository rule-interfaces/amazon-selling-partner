public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Promotion: Hashable, Sendable, JSON.Coded {
        @Named("reportSpecification")
        public var reportSpecification: Amazon.`Selling Partner`.ReportContents.Promotion.ReportSpecification
        public var promotions: [Amazon.`Selling Partner`.ReportContents.PromotionDetailsByPromotion]

        public init(reportSpecification: Amazon.`Selling Partner`.ReportContents.Promotion.ReportSpecification, promotions: [Amazon.`Selling Partner`.ReportContents.PromotionDetailsByPromotion]) {
            self.reportSpecification = reportSpecification
            self.promotions = promotions
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.Promotion.ReportSpecification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportOptions: Hashable, Sendable, JSON.Coded {
        @Named("promotionStartDateFrom")
        public var promotionStartDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("promotionStartDateTo")
        public var promotionStartDateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(promotionStartDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, promotionStartDateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.promotionStartDateFrom = promotionStartDateFrom
            self.promotionStartDateTo = promotionStartDateTo
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.Promotion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSpecification: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public var reportType: String
        @Named("reportOptions")
        public var reportOptions: Amazon.`Selling Partner`.ReportContents.Promotion.ReportSpecification.ReportOptions
        @Named("marketplaceIds")
        public var marketplaceIds: [String]

        public init(reportType: String, reportOptions: Amazon.`Selling Partner`.ReportContents.Promotion.ReportSpecification.ReportOptions, marketplaceIds: [String]) {
            self.reportType = reportType
            self.reportOptions = reportOptions
            self.marketplaceIds = marketplaceIds
        }
    }
}
