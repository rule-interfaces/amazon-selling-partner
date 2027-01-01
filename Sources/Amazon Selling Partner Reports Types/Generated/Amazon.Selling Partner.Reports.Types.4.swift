import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Reports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleList: Hashable, Sendable, JSON.Coded {
        @Named("reportSchedules")
        public var reportSchedules: [Amazon.`Selling Partner`.Reports.ReportSchedule]

        public init(reportSchedules: [Amazon.`Selling Partner`.Reports.ReportSchedule]) {
            self.reportSchedules = reportSchedules
        }
    }
}
