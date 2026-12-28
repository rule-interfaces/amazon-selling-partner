import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Reports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetReportsResponse: Hashable, Sendable, JSON.Coded {
        public var reports: [Amazon.SellingPartner.Reports.Report]
        @Named("nextToken")
        public var nextToken: String?

        public init(reports: [Amazon.SellingPartner.Reports.Report], nextToken: String? = nil) {
            self.reports = reports
            self.nextToken = nextToken
        }
    }
}
