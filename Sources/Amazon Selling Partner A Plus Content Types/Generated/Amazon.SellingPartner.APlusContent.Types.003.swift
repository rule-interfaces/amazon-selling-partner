import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchContentDocumentsResponse: Hashable, Sendable, JSON.Coded {
        @Named("contentMetadataRecords")
        public var contentMetadataRecords: [Amazon.SellingPartner.APlusContent.ContentMetadataRecord]
        public var warnings: [Amazon.SellingPartner.APlusContent.Error]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(contentMetadataRecords: [Amazon.SellingPartner.APlusContent.ContentMetadataRecord], warnings: [Amazon.SellingPartner.APlusContent.Error]? = nil, nextPageToken: String? = nil) {
            self.contentMetadataRecords = contentMetadataRecords
            self.warnings = warnings
            self.nextPageToken = nextPageToken
        }
    }
}
