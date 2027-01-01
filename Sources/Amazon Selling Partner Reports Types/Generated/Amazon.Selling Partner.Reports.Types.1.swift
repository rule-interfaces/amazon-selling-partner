import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Reports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetReportsResponse: Hashable, Sendable, JSON.Coded {
        public var reports: [Amazon.`Selling Partner`.Reports.Report]
        @Named("nextToken")
        public var nextToken: String?

        public init(reports: [Amazon.`Selling Partner`.Reports.Report], nextToken: String? = nil) {
            self.reports = reports
            self.nextToken = nextToken
        }
    }
}
