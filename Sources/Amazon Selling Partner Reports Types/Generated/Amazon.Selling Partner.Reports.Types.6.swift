public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Reports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSchedule: Hashable, Sendable, JSON.Coded {
        @Named("reportScheduleId")
        public var reportScheduleId: String
        @Named("reportType")
        public var reportType: String
        public var period: String
        @Named("marketplaceIds")
        public var marketplaceIds: [String]?
        @Named("reportOptions")
        public var reportOptions: [String: String]?
        @Named("nextReportCreationTime")
        public var nextReportCreationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            reportScheduleId: String,
            reportType: String,
            period: String,
            marketplaceIds: [String]? = nil,
            reportOptions: [String: String]? = nil,
            nextReportCreationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.reportScheduleId = reportScheduleId
            self.reportType = reportType
            self.period = period
            self.marketplaceIds = marketplaceIds
            self.reportOptions = reportOptions
            self.nextReportCreationTime = nextReportCreationTime
        }
    }
}
