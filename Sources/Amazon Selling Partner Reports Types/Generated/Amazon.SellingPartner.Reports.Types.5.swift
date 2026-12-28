import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Reports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateReportScheduleResponse: Hashable, Sendable, JSON.Coded {
        @Named("reportScheduleId")
        public var reportScheduleId: String

        public init(reportScheduleId: String) {
            self.reportScheduleId = reportScheduleId
        }
    }
}
