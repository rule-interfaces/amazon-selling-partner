import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHealthReportingDateRange: Hashable, Sendable, JSON.Coded {
        @Named("reportingDateTo")
        public var reportingDateTo: String
        @Named("reportingDateFrom")
        public var reportingDateFrom: String

        public init(reportingDateTo: String, reportingDateFrom: String) {
            self.reportingDateTo = reportingDateTo
            self.reportingDateFrom = reportingDateFrom
        }
    }
}
