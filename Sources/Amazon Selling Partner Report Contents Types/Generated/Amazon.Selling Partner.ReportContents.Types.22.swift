public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorTraffic: Hashable, Sendable, JSON.Coded {
        @Named("reportSpecification")
        public var reportSpecification: Amazon.`Selling Partner`.ReportContents.VendorTraffic.ReportSpecification
        @Named("trafficAggregate")
        public var trafficAggregate: [Amazon.`Selling Partner`.ReportContents.VendorTrafficTrafficAggregate]
        @Named("trafficByAsin")
        public var trafficByAsin: [Amazon.`Selling Partner`.ReportContents.VendorTrafficTrafficByAsin]

        public init(
            reportSpecification: Amazon.`Selling Partner`.ReportContents.VendorTraffic.ReportSpecification,
            trafficAggregate: [Amazon.`Selling Partner`.ReportContents.VendorTrafficTrafficAggregate],
            trafficByAsin: [Amazon.`Selling Partner`.ReportContents.VendorTrafficTrafficByAsin]
        ) {
            self.reportSpecification = reportSpecification
            self.trafficAggregate = trafficAggregate
            self.trafficByAsin = trafficByAsin
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorTraffic.ReportSpecification.ReportType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.ReportContents.VendorTraffic.ReportSpecification.ReportOptions.ReportPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAY": .day
            case "WEEK": .week
            case "MONTH": .month
            case "QUARTER": .quarter
            case "YEAR": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "DAY"
        case .week: "WEEK"
        case .month: "MONTH"
        case .quarter: "QUARTER"
        case .year: "YEAR"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorTraffic.ReportSpecification.ReportOptions {
    public enum ReportPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case quarter
        case year
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorTraffic.ReportSpecification {
    public enum ReportType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getVendorTrafficReport = "GET_VENDOR_TRAFFIC_REPORT"
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorTraffic.ReportSpecification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportOptions: Hashable, Sendable, JSON.Coded {
        @Named("reportPeriod")
        public var reportPeriod: Amazon.`Selling Partner`.ReportContents.VendorTraffic.ReportSpecification.ReportOptions.ReportPeriod

        public init(reportPeriod: Amazon.`Selling Partner`.ReportContents.VendorTraffic.ReportSpecification.ReportOptions.ReportPeriod) {
            self.reportPeriod = reportPeriod
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorTraffic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSpecification: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public let reportType: Amazon.`Selling Partner`.ReportContents.VendorTraffic.ReportSpecification.ReportType
        @Named("reportOptions")
        public var reportOptions: Amazon.`Selling Partner`.ReportContents.VendorTraffic.ReportSpecification.ReportOptions
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("dataStartTime")
        public var dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("dataEndTime")
        public var dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("marketplaceIds")
        public var marketplaceIds: [String]

        public init(
            reportOptions: Amazon.`Selling Partner`.ReportContents.VendorTraffic.ReportSpecification.ReportOptions,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            marketplaceIds: [String]
        ) {
            self.reportOptions = reportOptions
            self.lastUpdatedDate = lastUpdatedDate
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
            self.marketplaceIds = marketplaceIds
            self.reportType = .getVendorTrafficReport
        }

        private init(
            reportType: Amazon.`Selling Partner`.ReportContents.VendorTraffic.ReportSpecification.ReportType,
            reportOptions: Amazon.`Selling Partner`.ReportContents.VendorTraffic.ReportSpecification.ReportOptions,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            marketplaceIds: [String]
        ) {
            self.reportType = reportType
            self.reportOptions = reportOptions
            self.lastUpdatedDate = lastUpdatedDate
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
            self.marketplaceIds = marketplaceIds
        }
    }
}
