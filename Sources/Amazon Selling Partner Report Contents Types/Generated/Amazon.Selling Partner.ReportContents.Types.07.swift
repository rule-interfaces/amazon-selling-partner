public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerCoupon: Hashable, Sendable, JSON.Coded {
        @Named("reportSpecification")
        public var reportSpecification: Amazon.`Selling Partner`.ReportContents.SellerCoupon.ReportSpecification
        public var coupons: [Amazon.`Selling Partner`.ReportContents.SellerCouponCouponDetails]

        public init(reportSpecification: Amazon.`Selling Partner`.ReportContents.SellerCoupon.ReportSpecification, coupons: [Amazon.`Selling Partner`.ReportContents.SellerCouponCouponDetails]) {
            self.reportSpecification = reportSpecification
            self.coupons = coupons
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellerCoupon.ReportSpecification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportOptions: Hashable, Sendable, JSON.Coded {
        @Named("couponStartDateFrom")
        public var couponStartDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("couponStartDateTo")
        public var couponStartDateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(couponStartDateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, couponStartDateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.couponStartDateFrom = couponStartDateFrom
            self.couponStartDateTo = couponStartDateTo
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellerCoupon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSpecification: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public var reportType: String
        @Named("reportOptions")
        public var reportOptions: Amazon.`Selling Partner`.ReportContents.SellerCoupon.ReportSpecification.ReportOptions
        @Named("marketplaceIds")
        public var marketplaceIds: [String]

        public init(reportType: String, reportOptions: Amazon.`Selling Partner`.ReportContents.SellerCoupon.ReportSpecification.ReportOptions, marketplaceIds: [String]) {
            self.reportType = reportType
            self.reportOptions = reportOptions
            self.marketplaceIds = marketplaceIds
        }
    }
}
