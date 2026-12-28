import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Reports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleList: Hashable, Sendable, JSON.Coded {
        @Named("reportSchedules")
        public var reportSchedules: [Amazon.SellingPartner.Reports.ReportSchedule]

        public init(reportSchedules: [Amazon.SellingPartner.Reports.ReportSchedule]) {
            self.reportSchedules = reportSchedules
        }
    }
}
