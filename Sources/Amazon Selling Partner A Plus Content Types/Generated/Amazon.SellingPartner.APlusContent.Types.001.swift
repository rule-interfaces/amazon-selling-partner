import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContentDocumentAsinRelationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("asinMetadataSet")
        public var asinMetadataSet: [Amazon.SellingPartner.APlusContent.AsinMetadata]
        public var warnings: [Amazon.SellingPartner.APlusContent.Error]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(asinMetadataSet: [Amazon.SellingPartner.APlusContent.AsinMetadata], warnings: [Amazon.SellingPartner.APlusContent.Error]? = nil, nextPageToken: String? = nil) {
            self.asinMetadataSet = asinMetadataSet
            self.warnings = warnings
            self.nextPageToken = nextPageToken
        }
    }
}
