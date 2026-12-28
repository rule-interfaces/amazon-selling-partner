import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentRecord: Hashable, Sendable, JSON.Coded {
        @Named("contentReferenceKey")
        public var contentReferenceKey: String
        @Named("contentMetadata")
        public var contentMetadata: Amazon.SellingPartner.APlusContent.ContentMetadata?
        @Named("contentDocument")
        public var contentDocument: Amazon.SellingPartner.APlusContent.ContentDocument?

        public init(
            contentReferenceKey: String,
            contentMetadata: Amazon.SellingPartner.APlusContent.ContentMetadata? = nil,
            contentDocument: Amazon.SellingPartner.APlusContent.ContentDocument? = nil
        ) {
            self.contentReferenceKey = contentReferenceKey
            self.contentMetadata = contentMetadata
            self.contentDocument = contentDocument
        }
    }
}
