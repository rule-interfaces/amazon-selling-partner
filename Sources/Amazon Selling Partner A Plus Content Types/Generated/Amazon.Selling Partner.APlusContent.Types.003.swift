import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchContentDocumentsResponse: Hashable, Sendable, JSON.Coded {
        @Named("contentMetadataRecords")
        public var contentMetadataRecords: [Amazon.`Selling Partner`.APlusContent.ContentMetadataRecord]
        public var warnings: [Amazon.`Selling Partner`.APlusContent.Error]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(
            contentMetadataRecords: [Amazon.`Selling Partner`.APlusContent.ContentMetadataRecord],
            warnings: [Amazon.`Selling Partner`.APlusContent.Error]? = nil,
            nextPageToken: String? = nil
        ) {
            self.contentMetadataRecords = contentMetadataRecords
            self.warnings = warnings
            self.nextPageToken = nextPageToken
        }
    }
}
