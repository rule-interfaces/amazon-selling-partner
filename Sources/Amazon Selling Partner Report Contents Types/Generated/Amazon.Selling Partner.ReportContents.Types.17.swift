public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorNetPureProductMargin: Hashable, Sendable, JSON.Coded {
        @Named("reportSpecification")
        public var reportSpecification: Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMargin.ReportSpecification
        @Named("netPureProductMarginAggregate")
        public var netPureProductMarginAggregate: [Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMarginNetPureProductMarginAggregateDetails]
        @Named("netPureProductMarginByAsin")
        public var netPureProductMarginByAsin: [Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMarginNetPureProductMarginDetailsByAsin]

        public init(
            reportSpecification: Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMargin.ReportSpecification,
            netPureProductMarginAggregate: [Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMarginNetPureProductMarginAggregateDetails],
            netPureProductMarginByAsin: [Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMarginNetPureProductMarginDetailsByAsin]
        ) {
            self.reportSpecification = reportSpecification
            self.netPureProductMarginAggregate = netPureProductMarginAggregate
            self.netPureProductMarginByAsin = netPureProductMarginByAsin
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMargin.ReportSpecification.ReportType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMargin.ReportSpecification.ReportOptions.ReportPeriod {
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

extension Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMargin.ReportSpecification.ReportOptions {
    public enum ReportPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case quarter
        case year
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMargin.ReportSpecification {
    public enum ReportType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getVendorNetPureProductMarginReport = "GET_VENDOR_NET_PURE_PRODUCT_MARGIN_REPORT"
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMargin.ReportSpecification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportOptions: Hashable, Sendable, JSON.Coded {
        @Named("reportPeriod")
        public var reportPeriod: Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMargin.ReportSpecification.ReportOptions.ReportPeriod

        public init(reportPeriod: Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMargin.ReportSpecification.ReportOptions.ReportPeriod) {
            self.reportPeriod = reportPeriod
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMargin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSpecification: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public let reportType: Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMargin.ReportSpecification.ReportType
        @Named("reportOptions")
        public var reportOptions: Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMargin.ReportSpecification.ReportOptions
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("dataStartTime")
        public var dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("dataEndTime")
        public var dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("marketplaceIds")
        public var marketplaceIds: [String]

        public init(
            reportOptions: Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMargin.ReportSpecification.ReportOptions,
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
            self.reportType = .getVendorNetPureProductMarginReport
        }

        private init(
            reportType: Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMargin.ReportSpecification.ReportType,
            reportOptions: Amazon.`Selling Partner`.ReportContents.VendorNetPureProductMargin.ReportSpecification.ReportOptions,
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
