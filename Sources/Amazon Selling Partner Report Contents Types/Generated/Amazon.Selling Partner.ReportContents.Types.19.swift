public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorRealTimeSales: Hashable, Sendable, JSON.Coded {
        @Named("reportSpecification")
        public var reportSpecification: Amazon.`Selling Partner`.ReportContents.VendorRealTimeSales.ReportSpecification
        @Named("reportData")
        public var reportData: [Amazon.`Selling Partner`.ReportContents.VendorRealTimeSalesReportData]

        public init(
            reportSpecification: Amazon.`Selling Partner`.ReportContents.VendorRealTimeSales.ReportSpecification,
            reportData: [Amazon.`Selling Partner`.ReportContents.VendorRealTimeSalesReportData]
        ) {
            self.reportSpecification = reportSpecification
            self.reportData = reportData
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorRealTimeSales.ReportSpecification.ReportType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.ReportContents.VendorRealTimeSales.ReportSpecification {
    public enum ReportType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getVendorRealTimeSalesReport = "GET_VENDOR_REAL_TIME_SALES_REPORT"
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorRealTimeSales.ReportSpecification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportOptions: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String

        public init(currencyCode: String) {
            self.currencyCode = currencyCode
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorRealTimeSales {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSpecification: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public let reportType: Amazon.`Selling Partner`.ReportContents.VendorRealTimeSales.ReportSpecification.ReportType
        @Named("dataStartTime")
        public var dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("dataEndTime")
        public var dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceIds")
        public var marketplaceIds: [String]
        @Named("reportOptions")
        public var reportOptions: Amazon.`Selling Partner`.ReportContents.VendorRealTimeSales.ReportSpecification.ReportOptions

        public init(
            dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceIds: [String],
            reportOptions: Amazon.`Selling Partner`.ReportContents.VendorRealTimeSales.ReportSpecification.ReportOptions
        ) {
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
            self.marketplaceIds = marketplaceIds
            self.reportOptions = reportOptions
            self.reportType = .getVendorRealTimeSalesReport
        }

        private init(
            reportType: Amazon.`Selling Partner`.ReportContents.VendorRealTimeSales.ReportSpecification.ReportType,
            dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceIds: [String],
            reportOptions: Amazon.`Selling Partner`.ReportContents.VendorRealTimeSales.ReportSpecification.ReportOptions
        ) {
            self.reportType = reportType
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
            self.marketplaceIds = marketplaceIds
            self.reportOptions = reportOptions
        }
    }
}
