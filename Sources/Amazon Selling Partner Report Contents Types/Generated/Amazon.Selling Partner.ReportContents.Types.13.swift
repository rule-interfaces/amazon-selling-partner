public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerSearchTerms: Hashable, Sendable, JSON.Coded {
        @Named("reportSpecification")
        public var reportSpecification: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTerms.ReportSpecification
        @Named("dataByDepartmentAndSearchTerm")
        public var dataByDepartmentAndSearchTerm: [Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTermsDetailsByDepartmentAndSearchTerm]

        public init(
            reportSpecification: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTerms.ReportSpecification,
            dataByDepartmentAndSearchTerm: [Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTermsDetailsByDepartmentAndSearchTerm]
        ) {
            self.reportSpecification = reportSpecification
            self.dataByDepartmentAndSearchTerm = dataByDepartmentAndSearchTerm
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTerms.ReportSpecification.ReportType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTerms.ReportSpecification.ReportOptions.ReportPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAY": .day
            case "WEEK": .week
            case "MONTH": .month
            case "QUARTER": .quarter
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
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTerms.ReportSpecification.ReportOptions {
    public enum ReportPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case quarter
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTerms.ReportSpecification {
    public enum ReportType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getBrandAnalyticsSearchTermsReport = "GET_BRAND_ANALYTICS_SEARCH_TERMS_REPORT"
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTerms.ReportSpecification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportOptions: Hashable, Sendable, JSON.Coded {
        @Named("reportPeriod")
        public var reportPeriod: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTerms.ReportSpecification.ReportOptions.ReportPeriod

        public init(reportPeriod: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTerms.ReportSpecification.ReportOptions.ReportPeriod) {
            self.reportPeriod = reportPeriod
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTerms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSpecification: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public let reportType: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTerms.ReportSpecification.ReportType
        @Named("reportOptions")
        public var reportOptions: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTerms.ReportSpecification.ReportOptions
        @Named("dataStartTime")
        public var dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("dataEndTime")
        public var dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("marketplaceIds")
        public var marketplaceIds: [String]

        public init(
            reportOptions: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTerms.ReportSpecification.ReportOptions,
            dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            marketplaceIds: [String]
        ) {
            self.reportOptions = reportOptions
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
            self.marketplaceIds = marketplaceIds
            self.reportType = .getBrandAnalyticsSearchTermsReport
        }

        private init(
            reportType: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTerms.ReportSpecification.ReportType,
            reportOptions: Amazon.`Selling Partner`.ReportContents.SellingPartnerSearchTerms.ReportSpecification.ReportOptions,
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
