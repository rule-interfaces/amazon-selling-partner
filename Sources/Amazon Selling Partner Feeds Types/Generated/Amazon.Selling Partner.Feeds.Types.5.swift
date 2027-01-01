import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Feeds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedDocument: Hashable, Sendable, JSON.Coded {
        @Named("feedDocumentId")
        public var feedDocumentId: String
        public var url: String
        @Named("compressionAlgorithm")
        public var compressionAlgorithm: String?

        public init(feedDocumentId: String, url: String, compressionAlgorithm: String? = nil) {
            self.feedDocumentId = feedDocumentId
            self.url = url
            self.compressionAlgorithm = compressionAlgorithm
        }
    }
}
