public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostContentDocumentApprovalSubmissionResponse: Hashable, Sendable, JSON.Coded {
        public var warnings: [Amazon.`Selling Partner`.APlusContent.Error]?

        public init(warnings: [Amazon.`Selling Partner`.APlusContent.Error]? = nil) {
            self.warnings = warnings
        }
    }
}
