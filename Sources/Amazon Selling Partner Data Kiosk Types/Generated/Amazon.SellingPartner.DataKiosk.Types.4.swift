import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.DataKiosk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDocumentResponse: Hashable, Sendable, JSON.Coded {
        @Named("documentId")
        public var documentId: String
        @Named("documentUrl")
        public var documentUrl: String

        public init(documentId: String, documentUrl: String) {
            self.documentId = documentId
            self.documentUrl = documentUrl
        }
    }
}
