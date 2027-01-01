import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchContentPublishRecordsResponse: Hashable, Sendable, JSON.Coded {
        @Named("publishRecordList")
        public var publishRecordList: [Amazon.`Selling Partner`.APlusContent.PublishRecord]
        public var warnings: [Amazon.`Selling Partner`.APlusContent.Error]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(publishRecordList: [Amazon.`Selling Partner`.APlusContent.PublishRecord], warnings: [Amazon.`Selling Partner`.APlusContent.Error]? = nil, nextPageToken: String? = nil) {
            self.publishRecordList = publishRecordList
            self.warnings = warnings
            self.nextPageToken = nextPageToken
        }
    }
}
