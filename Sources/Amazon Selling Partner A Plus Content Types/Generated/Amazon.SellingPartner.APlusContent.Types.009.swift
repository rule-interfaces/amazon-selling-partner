public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateContentDocumentAsinRelationsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.SellingPartner.APlusContent.Error]
        public var warnings: [Amazon.SellingPartner.APlusContent.Error]?

        public init(errors: [Amazon.SellingPartner.APlusContent.Error], warnings: [Amazon.SellingPartner.APlusContent.Error]? = nil) {
            self.errors = errors
            self.warnings = warnings
        }
    }
}
