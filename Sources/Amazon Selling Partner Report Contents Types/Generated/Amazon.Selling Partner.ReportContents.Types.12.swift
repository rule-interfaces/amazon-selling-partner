public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerSearchQueryPerformance: Hashable, Sendable, JSON.Coded {
        @Named("reportSpecification")
        public var reportSpecification: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformance.ReportSpecification
        @Named("dataByAsin")
        public var dataByAsin: [Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceSearchQueryPerformanceData]

        public init(
            reportSpecification: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformance.ReportSpecification,
            dataByAsin: [Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformanceSearchQueryPerformanceData]
        ) {
            self.reportSpecification = reportSpecification
            self.dataByAsin = dataByAsin
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformance.ReportSpecification.ReportType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformance.ReportSpecification.ReportOptions.ReportPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WEEK": .week
            case "MONTH": .month
            case "QUARTER": .quarter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .week: "WEEK"
        case .month: "MONTH"
        case .quarter: "QUARTER"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformance.ReportSpecification.ReportOptions {
    public enum ReportPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case week
        case month
        case quarter
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformance.ReportSpecification {
    public enum ReportType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getBrandAnalyticsSearchQueryPerformanceReport = "GET_BRAND_ANALYTICS_SEARCH_QUERY_PERFORMANCE_REPORT"
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformance.ReportSpecification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportOptions: Hashable, Sendable, JSON.Coded {
        @Named("reportPeriod")
        public var reportPeriod: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformance.ReportSpecification.ReportOptions.ReportPeriod
        public var asin: String

        public init(reportPeriod: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformance.ReportSpecification.ReportOptions.ReportPeriod, asin: String) {
            self.reportPeriod = reportPeriod
            self.asin = asin
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSpecification: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public let reportType: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformance.ReportSpecification.ReportType
        @Named("reportOptions")
        public var reportOptions: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformance.ReportSpecification.ReportOptions
        @Named("dataStartTime")
        public var dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("dataEndTime")
        public var dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("marketplaceIds")
        public var marketplaceIds: [String]

        public init(
            reportOptions: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformance.ReportSpecification.ReportOptions,
            dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            marketplaceIds: [String]
        ) {
            self.reportOptions = reportOptions
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
            self.marketplaceIds = marketplaceIds
            self.reportType = .getBrandAnalyticsSearchQueryPerformanceReport
        }

        private init(
            reportType: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformance.ReportSpecification.ReportType,
            reportOptions: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchQueryPerformance.ReportSpecification.ReportOptions,
            dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            marketplaceIds: [String]
        ) {
            self.reportType = reportType
            self.reportOptions = reportOptions
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
            self.marketplaceIds = marketplaceIds
        }
    }
}
