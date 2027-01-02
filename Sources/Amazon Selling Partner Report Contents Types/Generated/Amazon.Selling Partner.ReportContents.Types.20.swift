public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorRealTimeTraffic: Hashable, Sendable, JSON.Coded {
        @Named("reportSpecification")
        public var reportSpecification: Amazon.`Selling Partner`.ReportContents.VendorRealTimeTraffic.ReportSpecification
        @Named("reportData")
        public var reportData: [Amazon.`Selling Partner`.ReportContents.VendorRealTimeTrafficReportData]

        public init(
            reportSpecification: Amazon.`Selling Partner`.ReportContents.VendorRealTimeTraffic.ReportSpecification,
            reportData: [Amazon.`Selling Partner`.ReportContents.VendorRealTimeTrafficReportData]
        ) {
            self.reportSpecification = reportSpecification
            self.reportData = reportData
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorRealTimeTraffic.ReportSpecification.ReportType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.ReportContents.VendorRealTimeTraffic.ReportSpecification {
    public enum ReportType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getVendorRealTimeTrafficReport = "GET_VENDOR_REAL_TIME_TRAFFIC_REPORT"
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorRealTimeTraffic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSpecification: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public let reportType: Amazon.`Selling Partner`.ReportContents.VendorRealTimeTraffic.ReportSpecification.ReportType
        @Named("dataStartTime")
        public var dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("dataEndTime")
        public var dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("marketplaceIds")
        public var marketplaceIds: [String]

        public init(dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, marketplaceIds: [String]) {
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
            self.marketplaceIds = marketplaceIds
            self.reportType = .getVendorRealTimeTrafficReport
        }

        private init(
            reportType: Amazon.`Selling Partner`.ReportContents.VendorRealTimeTraffic.ReportSpecification.ReportType,
            dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            marketplaceIds: [String]
        ) {
            self.reportType = reportType
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
            self.marketplaceIds = marketplaceIds
        }
    }
}
