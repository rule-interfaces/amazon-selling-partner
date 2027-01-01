public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateContentDocumentAsinRelationsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.`Selling Partner`.APlusContent.Error]
        public var warnings: [Amazon.`Selling Partner`.APlusContent.Error]?

        public init(errors: [Amazon.`Selling Partner`.APlusContent.Error], warnings: [Amazon.`Selling Partner`.APlusContent.Error]? = nil) {
            self.errors = errors
            self.warnings = warnings
        }
    }
}
