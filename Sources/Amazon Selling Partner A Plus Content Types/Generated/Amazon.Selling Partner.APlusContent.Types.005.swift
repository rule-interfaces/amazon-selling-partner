import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostContentDocumentResponse: Hashable, Sendable, JSON.Coded {
        @Named("contentReferenceKey")
        public var contentReferenceKey: String
        public var warnings: [Amazon.`Selling Partner`.APlusContent.Error]?

        public init(contentReferenceKey: String, warnings: [Amazon.`Selling Partner`.APlusContent.Error]? = nil) {
            self.contentReferenceKey = contentReferenceKey
            self.warnings = warnings
        }
    }
}
