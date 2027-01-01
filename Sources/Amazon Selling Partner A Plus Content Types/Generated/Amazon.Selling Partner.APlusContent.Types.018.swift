import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentMetadataRecord: Hashable, Sendable, JSON.Coded {
        @Named("contentReferenceKey")
        public var contentReferenceKey: String
        @Named("contentMetadata")
        public var contentMetadata: Amazon.`Selling Partner`.APlusContent.ContentMetadata

        public init(contentReferenceKey: String, contentMetadata: Amazon.`Selling Partner`.APlusContent.ContentMetadata) {
            self.contentReferenceKey = contentReferenceKey
            self.contentMetadata = contentMetadata
        }
    }
}
