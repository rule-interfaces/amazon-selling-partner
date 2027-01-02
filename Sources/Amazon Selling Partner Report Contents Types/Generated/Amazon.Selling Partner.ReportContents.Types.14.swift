public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorCoupon: Hashable, Sendable, JSON.Coded {
        @Named("reportSpecification")
        public var reportSpecification: Amazon.`Selling Partner`.ReportContents.VendorCoupon.ReportSpecification
        public var campaigns: [Amazon.`Selling Partner`.ReportContents.VendorCouponDetailsByCampaign]

        public init(reportSpecification: Amazon.`Selling Partner`.ReportContents.VendorCoupon.ReportSpecification, campaigns: [Amazon.`Selling Partner`.ReportContents.VendorCouponDetailsByCampaign]) {
            self.reportSpecification = reportSpecification
            self.campaigns = campaigns
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorCoupon.ReportSpecification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportOptions: Hashable, Sendable, JSON.Coded {
        @Named("campaignStartDateFrom")
        public var campaignStartDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("campaignStartDateTo")
        public var campaignStartDateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(campaignStartDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, campaignStartDateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.campaignStartDateFrom = campaignStartDateFrom
            self.campaignStartDateTo = campaignStartDateTo
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorCoupon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSpecification: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public var reportType: String
        @Named("reportOptions")
        public var reportOptions: Amazon.`Selling Partner`.ReportContents.VendorCoupon.ReportSpecification.ReportOptions
        @Named("marketplaceIds")
        public var marketplaceIds: [String]

        public init(reportType: String, reportOptions: Amazon.`Selling Partner`.ReportContents.VendorCoupon.ReportSpecification.ReportOptions, marketplaceIds: [String]) {
            self.reportType = reportType
            self.reportOptions = reportOptions
            self.marketplaceIds = marketplaceIds
        }
    }
}
