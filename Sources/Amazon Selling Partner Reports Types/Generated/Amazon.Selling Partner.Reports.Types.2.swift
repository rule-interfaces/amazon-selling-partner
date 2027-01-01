import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Reports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateReportResponse: Hashable, Sendable, JSON.Coded {
        @Named("reportId")
        public var reportId: String

        public init(reportId: String) {
            self.reportId = reportId
        }
    }
}
