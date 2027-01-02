public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndUserData: Hashable, Sendable, JSON.Coded {
        @Named("reportSpecification")
        public var reportSpecification: Amazon.`Selling Partner`.ReportContents.EndUserData.ReportSpecification
        @Named("endUserData")
        public var endUserData: [Amazon.`Selling Partner`.ReportContents.EndUserDataEndUserData]

        public init(reportSpecification: Amazon.`Selling Partner`.ReportContents.EndUserData.ReportSpecification, endUserData: [Amazon.`Selling Partner`.ReportContents.EndUserDataEndUserData]) {
            self.reportSpecification = reportSpecification
            self.endUserData = endUserData
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.EndUserData.ReportSpecification.ReportOptions.ReportPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAY": .day
            case "WEEK": .week
            case "MONTH": .month
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "DAY"
        case .week: "WEEK"
        case .month: "MONTH"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.EndUserData.ReportSpecification.ReportOptions {
    public enum ReportPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ReportContents.EndUserData.ReportSpecification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportOptions: Hashable, Sendable, JSON.Coded {
        @Named("reportPeriod")
        public var reportPeriod: Amazon.`Selling Partner`.ReportContents.EndUserData.ReportSpecification.ReportOptions.ReportPeriod?

        public init(reportPeriod: Amazon.`Selling Partner`.ReportContents.EndUserData.ReportSpecification.ReportOptions.ReportPeriod? = nil) {
            self.reportPeriod = reportPeriod
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.EndUserData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSpecification: Hashable, Sendable, JSON.Coded {
        @Named("reportType")
        public var reportType: String
        @Named("dataStartTime")
        public var dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("dataEndTime")
        public var dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("marketplaceIds")
        public var marketplaceIds: [String]
        @Named("reportOptions")
        public var reportOptions: Amazon.`Selling Partner`.ReportContents.EndUserData.ReportSpecification.ReportOptions?

        public init(
            reportType: String,
            dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            marketplaceIds: [String],
            reportOptions: Amazon.`Selling Partner`.ReportContents.EndUserData.ReportSpecification.ReportOptions? = nil
        ) {
            self.reportType = reportType
            self.dataStartTime = dataStartTime
            self.dataEndTime = dataEndTime
            self.marketplaceIds = marketplaceIds
            self.reportOptions = reportOptions
        }
    }
}
