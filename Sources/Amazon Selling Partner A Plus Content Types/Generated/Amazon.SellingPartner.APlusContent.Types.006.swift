import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetContentDocumentResponse: Hashable, Sendable, JSON.Coded {
        @Named("contentRecord")
        public var contentRecord: Amazon.SellingPartner.APlusContent.ContentRecord
        public var warnings: [Amazon.SellingPartner.APlusContent.Error]?

        public init(contentRecord: Amazon.SellingPartner.APlusContent.ContentRecord, warnings: [Amazon.SellingPartner.APlusContent.Error]? = nil) {
            self.contentRecord = contentRecord
            self.warnings = warnings
        }
    }
}
