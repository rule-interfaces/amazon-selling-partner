import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetContentDocumentResponse: Hashable, Sendable, JSON.Coded {
        @Named("contentRecord")
        public var contentRecord: Amazon.`Selling Partner`.APlusContent.ContentRecord
        public var warnings: [Amazon.`Selling Partner`.APlusContent.Error]?

        public init(contentRecord: Amazon.`Selling Partner`.APlusContent.ContentRecord, warnings: [Amazon.`Selling Partner`.APlusContent.Error]? = nil) {
            self.contentRecord = contentRecord
            self.warnings = warnings
        }
    }
}
