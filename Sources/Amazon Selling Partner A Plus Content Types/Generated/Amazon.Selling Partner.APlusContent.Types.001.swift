import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContentDocumentAsinRelationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("asinMetadataSet")
        public var asinMetadataSet: [Amazon.`Selling Partner`.APlusContent.AsinMetadata]
        public var warnings: [Amazon.`Selling Partner`.APlusContent.Error]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(asinMetadataSet: [Amazon.`Selling Partner`.APlusContent.AsinMetadata], warnings: [Amazon.`Selling Partner`.APlusContent.Error]? = nil, nextPageToken: String? = nil) {
            self.asinMetadataSet = asinMetadataSet
            self.warnings = warnings
            self.nextPageToken = nextPageToken
        }
    }
}
