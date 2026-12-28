import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchContentPublishRecordsResponse: Hashable, Sendable, JSON.Coded {
        @Named("publishRecordList")
        public var publishRecordList: [Amazon.SellingPartner.APlusContent.PublishRecord]
        public var warnings: [Amazon.SellingPartner.APlusContent.Error]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(publishRecordList: [Amazon.SellingPartner.APlusContent.PublishRecord], warnings: [Amazon.SellingPartner.APlusContent.Error]? = nil, nextPageToken: String? = nil) {
            self.publishRecordList = publishRecordList
            self.warnings = warnings
            self.nextPageToken = nextPageToken
        }
    }
}
