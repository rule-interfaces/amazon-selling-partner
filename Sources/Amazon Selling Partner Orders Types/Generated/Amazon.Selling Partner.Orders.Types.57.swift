import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemTaxCalculationBreakdown: Hashable, Sendable, JSON.Coded {
        @Named("reportingScheme")
        public var reportingScheme: String?

        public init(reportingScheme: String? = nil) {
            self.reportingScheme = reportingScheme
        }
    }
}
