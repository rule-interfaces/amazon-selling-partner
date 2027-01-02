public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorRealTimeInventory: Hashable, Sendable, JSON.Coded {
        @Named("reportSpecification")
        public var reportSpecification: Amazon.`Selling Partner`.ReportContents.VendorRealTimeInventory.ReportSpecification
        @Named("reportData")
        public var reportData: [Amazon.`Selling Partner`.ReportContents.VendorRealTimeInventoryReportData]

        public init(
            reportSpecification: Amazon.`Selling Partner`.ReportContents.VendorRealTimeInventory.ReportSpecification,
            reportData: [Amazon.`Selling Partner`.ReportContents.VendorRealTimeInventoryReportData]
        ) {
            self.reportSpecification = reportSpecification
            self.reportData = reportData
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorRealTimeInventory.ReportSpecification.ReportType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.ReportContents.VendorRealTimeInventory.ReportSpecification {
    public enum ReportType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getVendorRealTimeInventoryReport = "GET_VENDOR_REAL_TIME_INVENTORY_REPORT"
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorRealTimeInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSpecification: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public let reportType: Amazon.`Selling Partner`.ReportContents.VendorRealTimeInventory.ReportSpecification.ReportType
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
            self.reportType = .getVendorRealTimeInventoryReport
        }

        private init(
            reportType: Amazon.`Selling Partner`.ReportContents.VendorRealTimeInventory.ReportSpecification.ReportType,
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
