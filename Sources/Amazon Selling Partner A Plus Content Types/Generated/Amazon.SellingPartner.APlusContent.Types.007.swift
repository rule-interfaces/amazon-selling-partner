public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostContentDocumentApprovalSubmissionResponse: Hashable, Sendable, JSON.Coded {
        public var warnings: [Amazon.SellingPartner.APlusContent.Error]?

        public init(warnings: [Amazon.SellingPartner.APlusContent.Error]? = nil) {
            self.warnings = warnings
        }
    }
}
