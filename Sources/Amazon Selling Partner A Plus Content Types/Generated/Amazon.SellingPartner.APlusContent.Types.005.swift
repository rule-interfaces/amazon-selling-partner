import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostContentDocumentResponse: Hashable, Sendable, JSON.Coded {
        @Named("contentReferenceKey")
        public var contentReferenceKey: String
        public var warnings: [Amazon.SellingPartner.APlusContent.Error]?

        public init(contentReferenceKey: String, warnings: [Amazon.SellingPartner.APlusContent.Error]? = nil) {
            self.contentReferenceKey = contentReferenceKey
            self.warnings = warnings
        }
    }
}
