import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentRecord: Hashable, Sendable, JSON.Coded {
        @Named("contentReferenceKey")
        public var contentReferenceKey: String
        @Named("contentMetadata")
        public var contentMetadata: Amazon.`Selling Partner`.APlusContent.ContentMetadata?
        @Named("contentDocument")
        public var contentDocument: Amazon.`Selling Partner`.APlusContent.ContentDocument?

        public init(
            contentReferenceKey: String,
            contentMetadata: Amazon.`Selling Partner`.APlusContent.ContentMetadata? = nil,
            contentDocument: Amazon.`Selling Partner`.APlusContent.ContentDocument? = nil
        ) {
            self.contentReferenceKey = contentReferenceKey
            self.contentMetadata = contentMetadata
            self.contentDocument = contentDocument
        }
    }
}
